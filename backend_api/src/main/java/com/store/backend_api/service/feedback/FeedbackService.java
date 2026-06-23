package com.store.backend_api.service.feedback;

import com.store.backend_api.dto.feedback.CreateFeedbackRequest;
import com.store.backend_api.dto.feedback.FeedbackResponse;

public interface FeedbackService {

    FeedbackResponse createFeedback(
            CreateFeedbackRequest request
    );

    FeedbackResponse getFeedbackByOrder(
            Long orderId
    );
}