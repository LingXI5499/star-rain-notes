package com.starrainnotes.english.writing.article.controller;

import com.starrainnotes.common.result.ApiResponse;
import com.starrainnotes.english.knowledge.dto.RevisionDto;
import com.starrainnotes.english.writing.article.dto.WritingArticleDto.Article;
import com.starrainnotes.english.writing.article.dto.WritingArticleDto.Page;
import com.starrainnotes.english.writing.article.dto.WritingArticleDto.Request;
import com.starrainnotes.english.writing.article.service.WritingArticleService;
import lombok.RequiredArgsConstructor;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

/**
 * 英语随笔管理接口。
 * 读取要求内容管理权限，正文与版本写入要求编辑权限，公开状态单独要求发布权限。
 */
@RestController
@RequiredArgsConstructor
@RequestMapping("/api/admin/english/content/writing-articles")
@PreAuthorize("hasAuthority('english:content-read-admin')")
public class WritingArticleAdminController {
    private final WritingArticleService service;

    @GetMapping
    public ApiResponse<Page> list(
            @RequestParam(required=false) String search,
            @RequestParam(required=false) String state,
            @RequestParam(required=false) Long topicId,
            @RequestParam(required=false) Long genreId,
            @RequestParam(required=false) Long purposeId,
            @RequestParam(defaultValue="1") int page,
            @RequestParam(defaultValue="12") int size) {
        return ApiResponse.ok(service.listAdmin(search,state,topicId,genreId,purposeId,page,size));
    }

    @GetMapping("/{id}")
    public ApiResponse<Article> get(@PathVariable String id) {
        return ApiResponse.ok(service.getAdmin(id));
    }

    @PostMapping
    @PreAuthorize("hasAuthority('english:content-edit')")
    public ApiResponse<Article> create(@RequestBody Request request) {
        return ApiResponse.ok(service.create(request));
    }

    @PutMapping("/{id}")
    @PreAuthorize("hasAuthority('english:content-edit')")
    public ApiResponse<Article> save(@PathVariable String id,@RequestBody Request request) {
        return ApiResponse.ok(service.saveAdmin(id,request));
    }

    @PostMapping("/{id}/complete")
    @PreAuthorize("hasAuthority('english:content-edit')")
    public ApiResponse<Article> complete(@PathVariable String id,@RequestBody RevisionDto.Request request) {
        return ApiResponse.ok(service.completeAdmin(id,request.getRowVersion()));
    }

    @PostMapping("/{id}/{action:publish|withdraw}")
    @PreAuthorize("hasAuthority('english:content-publish')")
    public ApiResponse<Article> publish(@PathVariable String id,@PathVariable String action,@RequestBody Request request) {
        return ApiResponse.ok(service.publishAdmin(id,request.getRowVersion(),"publish".equals(action)));
    }

    @DeleteMapping("/{id}")
    @PreAuthorize("hasAuthority('english:content-edit')")
    public ApiResponse<Void> delete(@PathVariable String id) {
        service.deleteAdmin(id);return ApiResponse.ok(null);
    }

    @GetMapping("/{id}/revisions")
    public ApiResponse<RevisionDto.Page> revisions(
            @PathVariable String id,
            @RequestParam(defaultValue="1") int page,
            @RequestParam(defaultValue="12") int size) {
        return ApiResponse.ok(service.revisionsAdmin(id,page,size));
    }

    @GetMapping("/{id}/revisions/{no}")
    public ApiResponse<RevisionDto.Revision> revision(@PathVariable String id,@PathVariable long no) {
        return ApiResponse.ok(service.revisionAdmin(id,no));
    }

    @PostMapping("/{id}/revisions")
    @PreAuthorize("hasAuthority('english:content-edit')")
    public ApiResponse<RevisionDto.Revision> snapshot(@PathVariable String id,@RequestBody RevisionDto.Request request) {
        return ApiResponse.ok(service.snapshotAdmin(id,request));
    }

    @PostMapping("/{id}/revisions/{no}/restore")
    @PreAuthorize("hasAuthority('english:content-edit')")
    public ApiResponse<Article> restore(@PathVariable String id,@PathVariable long no,@RequestBody RevisionDto.Request request) {
        return ApiResponse.ok(service.restoreAdmin(id,no,request));
    }
}
