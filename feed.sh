#!/bin/bash

source config.sh

view_feed() {

while true
do

    echo
    echo "=== Your Feed ==="

    following_ids=$(grep "^$CURRENT_USER_ID|" "$FOLLOWS_FILE" | cut -d '|' -f2)

    index=1
    post_ids=""
    post_owners=""

    while IFS='|' read -r post_id user_id username content timestamp
    do
        show_post=false

        if [ "$user_id" = "$CURRENT_USER_ID" ]; then
            show_post=true
        fi

        for fid in $following_ids
        do
            if [ "$user_id" = "$fid" ]; then
                show_post=true
            fi
        done

        if [ "$show_post" = true ]; then

            like_count=$(grep -c "^$post_id|" "$LIKES_FILE")
            comment_count=$(grep -c "^$post_id|" "$COMMENTS_FILE")

            echo
            echo "$index)"
            echo "User: $username"
            echo "Post: $content"
            echo "Likes: $like_count"
            echo "Comments: $comment_count"

            post_ids="$post_ids $post_id"
            post_owners="$post_owners $user_id"

            index=$((index+1))
        fi

    done < <(sort -t '|' -k5 -nr "$POSTS_FILE")

    if [ $index -eq 1 ]; then
        echo "No posts yet"
        return
    fi

    echo
    echo "1 Like"
    echo "2 Comment"
    echo "3 View Comments"
    echo "4 Back"

    read -p "Choose option: " option

    if [ "$option" = "4" ]; then
        return
    fi

    # ===== INTERACTION LOGIC WILL BE ADDED HERE =====

done

}