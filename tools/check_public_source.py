"""Print only paths for private configuration, artifacts, or credential matches."""
import subprocess
from pathlib import PurePosixPath


def main():
    tracked = subprocess.check_output(['git', 'ls-files', '-z']).decode('utf-8')
    private_dirs = {'history', '.local', '.cache', 'dist', 'target', 'node_modules', 'fsdownload'}
    findings = set()
    for name in filter(None, tracked.split('\0')):
        path = PurePosixPath(name)
        private_config = (
            (path.name.startswith('.env') and path.name != '.env.example')
            or (path.name.endswith(('-secret.yml', '-secret.yaml')) and path.name.startswith('application-'))
            or path.suffix.lower() in {'.pem', '.key', '.pfx', '.p12', '.dump'}
        )
        if private_config or private_dirs.intersection(path.parts[:-1]):
            findings.add(name)

    checks = [
        (r'gh[pousr]_[A-Za-z0-9]{30,}|github_pat_[A-Za-z0-9_]{40,}|-----BEGIN (RSA |OPENSSH |EC )?PRIVATE KEY-----', []),
        (r'[A-Za-z]:[\\/](work|code|resources|Develop)[\\/]',
         ['star-rain-notes-site/src/content-data', 'backend/content']),
    ]
    for pattern, scope in checks:
        result = subprocess.run(['git', '-c', 'core.quotepath=false', 'grep', '--cached', '-IlE', '-e', pattern, '--', *scope],
                                capture_output=True, check=False)
        if result.returncode not in (0, 1):
            raise RuntimeError('Cannot inspect tracked source')
        findings.update(result.stdout.decode('utf-8').splitlines())
    for path in sorted(findings):
        print(path)
    if not findings:
        print('Public source check passed.')
    return bool(findings)


if __name__ == '__main__':
    raise SystemExit(main())
