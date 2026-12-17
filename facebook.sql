-- 1.View users’s all posts and display the number of likes and number
-- of comments to that post. 
SELECT user_post.post_id,
      COUNT(post_like.post_id)AS no_of_like,
      COUNT(post_comment.post_id) AS no_of_comments
FROM user_post
INNER JOIN post_like
ON user_post.post_id=post_like.post_id
INNER JOIN post_comment
ON post_like.post_id=post_comment.post_id
GROUP BY user_post.post_id;
-- 2.Display the comments posted by the user.
select user_profile.user_id,
		user_profile.first_name,
		post_comment.comment_text
FROM post_comment
INNER JOIN user_profile
ON post_comment.user_id=user_profile.user_id;
-- 3.Display the online friends of a particular user.
SELECT
    f.friend_user_id,
    u.first_name,
    u.is_online
FROM friends f
INNER JOIN user_profile u
ON f.friend_user_id = u.user_id
WHERE f.user_id = 2
AND u.is_online = TRUE
AND f.status = 'Accepted'
AND f.user_id<>u.user_id;
-- 4.Display the Group name, number of members of that Group and
-- admin of that Group.
SELECT "group".group_name,
	   COUNT(distinct group_admin.user_id) AS admin_count,
	   COUNT(distinct group_member.user_id) AS member_count
FROM "group"
INNER JOIN group_admin
ON "group".group_id=group_admin.group_id
INNER JOIN group_member
ON "group".group_id=group_member.group_id
GROUP BY "group".group_name ,"group".group_id;
-- 5.Display the Members of the particular Group.
SELECT "group".group_name,
	   COUNT(distinct group_admin.user_id) AS admin_count,
	   COUNT(distinct group_member.user_id) AS member_count
FROM "group"
INNER JOIN group_admin
ON "group".group_id=group_admin.group_id
INNER JOIN group_member
ON "group".group_id=group_member.group_id
GROUP BY "group".group_name ,"group".group_id
HAVING "group".group_id=101;
-- 6.Display post which don’t have any like.
SELECT p.post_id, p.content
FROM user_post p
WHERE NOT EXISTS
(
    SELECT 1
    FROM post_like l
    WHERE l.post_id = p.post_id
);
-- 7.Display post which don’t have any comment.
SELECT p.post_id, p.content
FROM user_post p
LEFT JOIN post_comment c
ON p.post_id = c.post_id
WHERE c.comment_id IS NULL;
-- 8.Display post which are liked by user's friend.
SELECT l.like_id,l.post_id,f.friend_user_id 
FROM friends f 
INNER JOIN post_like l
ON f.friend_user_id=l.user_id
WHERE l.post_id IS  NOT NULL;
-- 9.Display Comments of a particular user which are liked by 
-- user’s friends.
SELECT c.comment_id, c.comment_text,
       l.like_id, f.friend_user_id
FROM friends f
INNER JOIN post_like l
ON f.friend_user_id = l.user_id
INNER JOIN post_comment c
ON c.comment_id = l.comment_id
WHERE f.user_id = 2
AND c.user_id = 2
AND l.like_type = 'Like';

-- 10. Display Posts of a particular user which are liked by user’s 
-- friends.
SELECT l.like_id, l.post_id,
       f.friend_user_id, p.user_id
FROM friends f
INNER JOIN post_like l
ON f.friend_user_id = l.user_id
INNER JOIN user_post p
ON p.post_id = l.post_id
WHERE f.user_id = 2
AND p.user_id = 2
AND f.status = 'Accepted';
-- 11.Display Posts to particular group and also display the user’s 
-- name who posted it.
SELECT p.post_id,
       p.content,
       g.group_name,
       u.first_name,
       u.last_name
FROM user_post p
INNER JOIN user_profile u
ON p.user_id = u.user_id
INNER JOIN "group" g
ON p.group_id = g.group_id
WHERE g.group_id = 101;
-- 12.Display posts of a group that is not liked by anyone.
SELECT p.post_id,
       p.content,
       g.group_name,
       u.first_name,
       u.last_name
FROM user_post p
INNER JOIN user_profile u
ON p.user_id = u.user_id
INNER JOIN "group" g
ON p.group_id = g.group_id
WHERE g.group_id = 101
AND p.post_id NOT IN
(
    SELECT l.post_id
    FROM post_like l
    WHERE l.post_id IS NOT NULL
);