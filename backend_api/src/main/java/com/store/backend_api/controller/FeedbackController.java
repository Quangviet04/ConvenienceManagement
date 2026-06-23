package com.store.backend_api.controller;

import com.store.backend_api.dto.feedback.CreateFeedbackRequest;
import com.store.backend_api.dto.feedback.FeedbackResponse;
import com.store.backend_api.service.feedback.FeedbackService;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/feedbacks")
@RequiredArgsConstructor
public class FeedbackController {

    private final FeedbackService feedbackService;

    @PostMapping
    public FeedbackResponse createFeedback(
            @RequestBody CreateFeedbackRequest request
    ) {

        return feedbackService.createFeedback(request);
    }

    @GetMapping("/order/{orderId}")
    public FeedbackResponse getFeedback(
            @PathVariable Long orderId
    ) {

        return feedbackService
                .getFeedbackByOrder(orderId);
    }
}