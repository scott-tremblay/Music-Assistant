# cs207-final-project-sjt40-lmb142-as1120-jrb160

## Description

We are going to make an app that is designed to help you listen to more music one way or another. It will leverage the MusicKit API to access the Apple Music catalog, as well as a user's Apple Music library if they are subscribed, to fetch top songs, albums, and artists upon user request. For subscribers, we plan to be able to use songs in the user's library to learn what kinds of music they like and give a suggested list of songs based on that. We also want to include a feature that takes a few songs from a user's playlist and a few from the Apple Music catalog to form a kind of daily listen list. The whole idea behind the app would be to help the user find new music, listen to old music, and organize their playlists.

## iOS/API Technologies

MusicKit is the main API we will be using. It allows us to extract nearly anything from Apple Music, including songs, albums, artists, genres, playlists, radio stations, and curators. You can search for any of those on the catalog, filter your search by genre and other factors, find songs on the top charts, and access a user's entire library on their device. This gives us lots of flexibility on what we can do with the app.

We plan on using lots of the iOS features that we have learned so far. Nearly anything that will be shown will be in a list view, whether that be suggested songs, songs in a playlist, popular artists, and each will have a detailed view page with more information, allowing us to use the common ListView/DetailView structure we've seen a lot. We will be able to display various images too for album covers, playlist covers, artists profiles, etc. We could utilize a Form to create a new or edit an existing playlist. We think a good use of a Picker could be to pick a certain genre and that will reflect what kinds of songs are displayed from the top charts. We also think a tab bar at the bottom is a great way to organize the top level screens that the user can see. 

## Sources of Complexity

The MusicKit API is a little more involved than the others, and having to develop on our own device each time we want to build may be a bit frustrating but it should not be a big issue. We think that the idea of getting recommended songs from the Apple Music catalog based on information on the songs from a user's library could be challenging since that is what all music streaming apps try to do best to outperform their competition. We should just be able to keep it simple and get a simple attribute from a song like its genre and just use that give songs from the catalog with the same genre. Lastly, we would have to come up with a solution for users without an Apple Music subscription. The app would not be able to access their library, of course, so we would have to come up with another way for the app to provide them with songs to listen to. 

