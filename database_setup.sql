CREATE TABLE FeedbackAspects (
    aspect_id INT IDENTITY(1,1) PRIMARY KEY,
    review_id INT,
    aspect VARCHAR(100),
    sentiment VARCHAR(20),
    confidence FLOAT,

    FOREIGN KEY (review_id)
        REFERENCES CustomerFeedback(review_id)
);


BEGIN TRANSACTION;

DELETE FROM FeedbackAspects
WHERE review_id IN (2, 5, 6);

DELETE FROM CustomerFeedback
WHERE review_id IN (2, 5, 6);

COMMIT TRANSACTION;


SELECT
   *
FROM CustomerFeedback
--WHERE review_text = 'The delivery was terrible.'
ORDER BY review_id;