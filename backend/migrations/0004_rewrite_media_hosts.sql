-- The workers.dev account subdomain changed from "bragz87" to "metromanila-frontend".
-- Uploads store the absolute URL of the file (built from the backend's address at
-- upload time), so rows created before the change still point at the old host and
-- their images/videos no longer load. Rewrite the old host to the new one.
-- Safe to re-run: rows that already use the new host are not matched.

UPDATE photos
SET image_url = REPLACE(image_url,
  'https://myfirstwebsite.bragz87.workers.dev/',
  'https://myfirstwebsite.metromanila-frontend.workers.dev/')
WHERE image_url LIKE 'https://myfirstwebsite.bragz87.workers.dev/%';

UPDATE videos
SET video_url = REPLACE(video_url,
  'https://myfirstwebsite.bragz87.workers.dev/',
  'https://myfirstwebsite.metromanila-frontend.workers.dev/')
WHERE video_url LIKE 'https://myfirstwebsite.bragz87.workers.dev/%';

UPDATE videos
SET thumbnail_url = REPLACE(thumbnail_url,
  'https://myfirstwebsite.bragz87.workers.dev/',
  'https://myfirstwebsite.metromanila-frontend.workers.dev/')
WHERE thumbnail_url LIKE 'https://myfirstwebsite.bragz87.workers.dev/%';
