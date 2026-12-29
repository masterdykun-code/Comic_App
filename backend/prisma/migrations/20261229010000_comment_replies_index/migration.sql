-- CreateIndex
CREATE INDEX "comments_parent_id_story_id_status_created_at_id_idx" ON "comments"("parent_id", "story_id", "status", "created_at", "id");
