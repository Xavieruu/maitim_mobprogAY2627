# Maitim, Ashton Xavier E.
# 2024 - 1003651
# INF241


# Laboratory 0: Discussion

During the production of this Laboratory Activity, the challenge that I encountered was during the creation of the repository and pushing my own repository to my github. Before we proceed to the pushing, when I created the flutter project everything went smoothly and coding in flutter felt refreshing compared to other languages. Now proceeding to the coding itself, it was confusing at first but after learning the basic flow and understanding how the language work based on the program that was already set-up after creating the flutter project. So going back, the challenge that I had the most difficult time was when pushing the repo because I made a minor mistake on pushing.

# Laboratory 1: Discussion

During the production of this Lab. Act 1, I had one challenge the specifically I had a hard time when changing and resizing the size of the image to match the size of the icons. I had to learn and understand how flutter works on my mobile, so it does not show the actual size of the image itself. In doing so, it helped me understand the basic principle of how this should work.  

# Laboratory 2: Discussion

During the production of this Lab. Act 2, I stored the posts and notifications in lists and used ListView.builder and ListView.separated, so each entry becomes one widget and adding more is just adding another entry. Each post has its own likes, date, and image setting (photo, placeholder, or none). I also made the AppBar title change per tab, added a Profile tab, and changed the app name and colors.

My challenges were small mistakes: Flutter already has a Notification class so I had to import mine with a name (as notif), I used a stateless widget with a State class, and I had a font size typo. Fixing the first error in the Problems tab usually cleared the rest.

# Laboratory 3: Discussion

During the production of Lab. Act 3, the challenges that I encountered was after renaming the files and classes, the imports in the other screens broke until I updated every file that used them including some names inside the files. The TabBarView also needs a fixed height inside the scroll view, which leaves blank space under the shorter tabs. I addressed these by fixing the first error in the Problems tab and testing each tab one at a time to make sure.

# Laboratory 4: Discussion

During the production of Lab. Act 4, I made the PostCard and the notification items clickable by wrapping them in an InkWell that pushes the DetailScreen with Navigator.push, passing the name, content, date, likes and images. The challenge that I encountered was the like counter, because the DetailScreen in the snippet is a StatelessWidget, so the number could not change on the screen. I changed it to a StatefulWidget and used setState to add one like every time the button is pressed. Another one is that CustomInformation now has new parameters (profileImageUrl, atProfile, date, imageUrl, numOfLikes), so I had to update the notification screen and the About tab in the profile to use them. The notification icon is now a round image, and it still shows the person icon when there is no image.