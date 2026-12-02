# news

A Simple Flutter project - news application. 

## Getting Started
 Packages Used:

  #  flutter_dotenv
      - to store and fetch the endpoint and the apikeys (for future use -if any)
  #  http
      - to handle the server request
  #  flutter_bloc
      - for state management
  #  intl
      - to convert and handle dates
  #  connectivity_plus
      - to check the internet connectivity 
  #  url_launcher
     - to launch the given external site url 
       from the app


Set Up Primary Steps:
   # InternetConnectionBloc
     - to check the internet connection for displaying no 
        internet screens in case if there is no internet connection
   # Articles Bloc
     - ArticlesBloc helps in loading the articles through the api and 
       display 
     - This also handles the error and status error case
        also loading at loading state and error message at error state

   # Article List Screen
      -  The articles list screen displays the list of articles
         with the data fetched from the api.
      
      - The first set of loaded datas are seen when scrolled to the bottom the data
         again fetches another set of data with next url 


   # ArticleDetails Screen 
      - The details screen opens on click of a list item in the list screen
      - This provides link to the full article reference page
      - Can swipe forward or back to view the next or previous
        article corrsepondingly.


## App Screenshots

### Articles List Screen

<!--suppress ALL -->
<p align="center">
  <img src="assets/screenshots/articles_list_page.jpeg" alt="Articles List Screen" width="450">
</p>

### Search Screen

<p align="center">
  <img src="assets/screenshots/articles_search_list_page.jpeg" alt="Articles Search Screen" width="450">
</p>

### Article Detail Screen

<p align="center">
  <img src="assets/screenshots/news_app_1.jpeg" alt="Article Detail Screen" width="350">
  <img src="assets/screenshots/news_detail_2.jpeg" alt="Article Detail Screen" width="350">
</p>
