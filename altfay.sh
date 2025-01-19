cd ~/altfay
bash start.sh&
gnome-terminal --tab -- bash -c "cd ~/Myprojects/altfay-media; bundle exec puma -p 4000; exec bash&"
wait
