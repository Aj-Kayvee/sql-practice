-- DataLemur: Page With No Likes (Facebook, Easy)
-- Task: Return the IDs of Facebook pages that have zero likes,
--       sorted by page_id in ascending order.

-- Approach:
-- 1. Start FROM pages (the full list), so every page is kept.
-- 2. LEFT JOIN page_likes ON matching page_id.
--    Pages with no likes stay in the result, but their
--    page_likes columns are empty (NULL).
-- 3. WHERE page_likes.user_id IS NULL keeps only those unliked pages.

-- Lessons:
-- - LEFT JOIN + IS NULL finds rows that have NO match in another table.
-- - FROM / JOIN take table names only; SELECT, ON, WHERE, ORDER BY take columns.
-- - When both tables share a column (page_id), write table.column.
-- - Check NULL with IS NULL, never = NULL.


SELECT pages.page_id FROM pages
LEFT JOIN page_likes
ON pages.page_id = page_likes.page_id
WHERE page_likes.user_id IS NULL
ORDER by pages.page_id ASC;
