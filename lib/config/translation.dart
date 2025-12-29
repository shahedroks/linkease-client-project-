import 'package:get/get.dart';

class Messages extends Translations {
  @override
  Map<String, Map<String, String>> get keys => {
        'en_US': En().messages, // English
        'de_DE': De().messages, // German
        'es_ES': Es().messages, // Spanish
      };
}

class En {
  Map<String, String> get messages => {
        "Uploading images...": "Uploading images...",
        "Images uploaded successfully!": "Images uploaded successfully!",
        "Failed to upload images:": "Failed to upload images:",
        "Next": "Next",
        "Select at least 1 image": "Select at least 1 image",
        "Skip": "Skip",
        "Find like-minded People near you": "Find like-minded People near you",
        "Catch Up with other Travelers and Families":
            "Catch Up with other Travelers and Families",
        "Chat with other Travelers around the World":
            "Chat with other Travelers around the World",
        "Discuss important topics in specific Groups":
            "Discuss important topics in specific Groups",
        "A View into the Future": "A View into the Future",
        "Explore the Map and meet with new people and families around you. Filter for age, language, interests, travel-type and more.":
            "Explore the Map and meet with new people and families around you. Filter for age, language, interests, travel-type and more.",
        "Find new play-buddies for your kids by searching for a specific age.":
            "Find new play-buddies for your kids by searching for a specific age.",
        "Plan your next trip or adventure together or just discuss the latest news.":
            "Plan your next trip or adventure together or just discuss the latest news.",
        "Ask for advice and stay informed in designated public groups for specific topics. Or even create your own group for you and your friends.":
            "Ask for advice and stay informed in designated public groups for specific topics. Or even create your own group for you and your friends.",
        "See where other travelers will be in 1 week, 2 weeks or even a month and plan to catch up":
            "See where other travelers will be in 1 week, 2 weeks or even a month and plan to catch up",
        "Change Password": "Change Password",
        "Please type in your email to change your\npassword":
            "Please type in your email to change your\npassword",
        "Enter your email address": "Enter your email address",
        "Send": "Send",
        "Forgot Password": "Forgot Password",
        "Please type in your email to reset your\npassword":
            "Please type in your email to reset your password",
        "Enter Your Password": "Enter Your Password",
        "Log In": "Log In",
        "OR": "OR",
        "Forgot password?": "Forgot password?",
        "Don’t have an account?": "Don’t have an account?",
        "Sign Up": "Sign Up",
        "First name": "First name",
        "Last Name": "Last Name",
        "Bio": "Bio",
        "Select Gender": "Select Gender",
        "Date of Birth": "Date of Birth",
        "Country of Origin": "Country of Origin",
        "Travel Style": "Travel Style",
        "What kind of traveler are you?": "What kind of traveler are you?",
        "Select at least 1 kind": "Select at least 1 kind",
        "Sailor": "Sailor",
        "Backpacker": "Backpacker",
        "Traveling Family": "Traveling Family",
        "Solo-Traveler": "Solo-Traveler",
        "Camper": "Camper",
        "Digital Nomad": "Digital Nomad",
        "Traveling couple": "Traveling couple",
        "Confirm Password": "Confirm Password",
        "Already have an account?": "Already have an account?",
        "Login": "Login",
        "Yes, 1 Child": "Yes, 1 Child",
        "Yes, 2 Children": "Yes, 2 Children",
        "Yes, 3 Children": "Yes, 3 Children",
        "Yes, 4 Children": "Yes, 4 Children",
        "No": "No",
        "Adventure (Hiking, Biking, Rafing":
            "Adventure (Hiking, Biking, Rafing",
        "Relaxation (Beaches, Spas)": "Relaxation (Beaches, Spas)",
        "Nature (National Parks, Wildlife)":
            "Nature (National Parks, Wildlife)",
        "Food & Drink (Local Cuisine, Wine Tours)":
            "Food & Drink (Local Cuisine, Wine Tours)",
        "City Life (Shopping, Nightlife)": "City Life (Shopping, Nightlife)",
        "Spiritual & Wellness (Retreats, Meditation)":
            "Spiritual & Wellness (Retreats, Meditation)",
        "Family-Friendly Activities": "Family-Friendly Activities",
        "Sports (Skiing, Surfing, Golf)": "Sports (Skiing, Surfing, Golf)",
        "Technology & Innovation (Visiting Tech Hubs, Conferences)":
            "Technology & Innovation (Visiting Tech Hubs, Conferences)",
        "Hotels": "Hotels",
        "Hostels": "Hostels",
        "Luxury Resorts": "Luxury Resorts",
        "Camping/Outdoor": "Camping/Outdoor",
        "Vacation Rentals (Airbnb, etc.)": "Vacation Rentals (Airbnb, etc.)",
        "Couchsurfing": "Couchsurfing",
        "Boutique Hotels": "Boutique Hotels",
        "Doesn't Matter / I'm Open to Anything":
            "Doesn't Matter / I'm Open to Anything",
        "Meet with other like-minded travelers":
            "Meet with other like-minded travelers",
        "Find travel partners": "Find travel partners",
        "Find buddies to play for my kids": "Find buddies to play for my kids",
        "Meet other singles (maybe the love of my life)":
            "Meet other singles (maybe the love of my life)",
        "North America": "North America",
        "Europe": "Europe",
        "Asia": "Asia",
        "South America": "South America",
        "Africa": "Africa",
        "Oceania": "Oceania",
        "Middle East": "Middle East",
        "Remote Destinations": "Remote Destinations",
        "English": "English",
        "German": "German",
        "Spanish": "Spanish",
        "French": "French",
        "Other": "Other",
        "back": "back",
        "travel_style": "Travel Style",
        "do_you_travel_with_children": "Do you travel with children?",
        "please_enter_the_age_of_the_children":
            "Please enter the age of the children",
        "child": "Child",
        "enter_age_in_numbers": "Enter age in numbers i.e 5",
        "enter_the_year_of_birth": "Enter the year of birth",
        "enter_the_exact_date_of_birth": "Enter the exact date of birth",
        "or": "OR",
        "next": "Next",
        "what_are_your_main_interests":
            "What are your main interests\nwhile traveling?",
        "select_at_least_one_interest": "Select at least 1 interest",
        "What type of accommodation do you prefer?":
            "What type of accommodation do you prefer?",
        "Select at least 1 Accomodation": "Select at least 1 Accomodation",
        "What are you looking for - what\nconnections do you want to\nmake?":
            "What are you looking for - what\nconnections do you want to\nmake?",
        "Select at least 1 Connection": "Select at least 1 Connection",
        "Which regions do you most want\nto explore ?":
            "Which regions do you most want\nto explore ?",
        "Which languages do you speak?": "Which languages do you speak?",
        "Select at least 1 Region": "Select at least 1 Region",
        "Select at least 1 Language": "Select at least 1 Language"
            "Select at least 1 Language",
        "Let‘s get to know you better Help us personalize your experience.":
            "Let‘s get to know you better Help us personalize your experience.",
        "This will only take a couple of minutes.":
            "This will only take a couple of minutes.",
        "Start": "Start",
        "Campers": "Campers",
        "Solo-Travelers": "Solo-Travelers",
        "Traveling families": "Traveling families",
        "Backpackers": "Backpackers",
        "Sallors": "Sallors",
        "Digital Nomads": "Digital Nomads",
        "Find Like-Minded Travelers\nAnd Make New Friends":
            "Find Like-Minded Travelers\nAnd Make New Friends",
        "Connect with fellow adventurers who share your passions, and start exploring the world together!":
            "Connect with fellow adventurers who share your passions, and start exploring the world together!",
        "Get Started": "Get Started",
        "Account Linked": "Account Linked",
        "instagram": "instagram",
        "facebook": "facebook",
        "X": "X",
        "Save": "Save",
        "Add Routes": "Add Routes",
        "Select Date": "Select Date",
        "Select Date Placeholder": "Select Date",
        "Select Country": "Select Country",
        "No routes added yet.": "No routes added yet.",
        "Add Route": "Add Route",
        "Vietnam": "Vietnam",
        "Adventure (Hiking, Biking, Rafing)":
            "Adventure (Hiking, Biking, Rafing)",
        "Culture (Museums, Historical Sites)":
            "Culture (Museums, Historical Sites)",
        "Edit Profile": "Edit Profile",
        "years": "years",
        "bio": "bio",
        "fb": "fb",
        "insta": "insta",
        "xx": "xx",
        "A dwarf who brings a standard along with him to measure his own size, take my word, is a dwarf in more articles.":
            "A dwarf who brings a standard along with him to measure his own size, take my word, is a dwarf in more articles.",
        "Enable Location Access To Help You Find Local Connections":
            "Enable Location Access To Help You Find Local Connections",
        "You can allow automatic location sharing":
            "You can allow automatic location sharing",
        "Manually set your location within the app at any time":
            "Manually set your location within the app at any time",
        "Use My Location": "Use My Location",
        "I set my location manually": "I set my location manually",
        "Male": "Male",
        "Female": "Female",
        "1 child": "1 child",
        "2 children": "2 children",
        "3 children": "3 children",
        "4 children": "4 children",
        "5 children": "5 children",
        "Family": "Family",
        "Hotel": "Hotel",
        "Hostel": "Hostel",
        "Cabin": "Cabin",
        "Apartment": "Apartment",
        "Friend": "Friend",
        "Love": "Love",
        "Filters": "Filters",
        "Interest": "Interest",
        "Accommodation Prefer": "Accommodation Prefer",
        "Looking For": "Looking For",
        "Regions to Explore": "Regions to Explore",
        "Language": "Language",
        "Kids": "Kids",
        "Kids Age": "Kids Age",
        "Traveler Age": "Traveler Age",
        "Explore": "Explore",
        "Matches": "Matches",
        "Feed": "Feed",
        "Chat": "Chat",
        "Groups": "Groups",
        "Profile": "Profile",
        "Membership": "Membership",
        "Settings": "Settings",
        "Log Out": "Log Out",
        "Today": "Today",
        "1 Week": "1 Week",
        "2 Weeks": "2 Weeks",
        "1 Month": "1 Month",
        "People": "People",
        "Places": "Places",
        "Search here...": "Search here...",
        "No Images Available": "No Images Available",
        "12 Km": "12 Km",
        "Children:": "Children:",
        "Next Destination:": "Next Destination:",
        "Interest:": "Interest:",
        "Info": "Info",
        "Posts": "Posts",
        "Friends": "Friends",
        "Dev Brick": "Dev Brick",
        "USA": "USA",
        "Kind of traveler i am:": "Kind of traveler i am: ",
        "Preffered Accomodation:": "Preffered Accomodation:",
        "Languages:": "Languages:",
        "Preffered Regions:": "Preffered Regions:",
        "Routes:": "Routes:",
        "Enter Location": "Enter Location",
        "Add Location": "Add Location",
        "My location": "My location",
        "Subscription": "Subscription",
        "Location": "Location",
        "Try": "Try",
        "Premium": "Premium",
        "For Free!": "For Free!",
        "Get Unlimited Access": "Get Unlimited Access",
        "Get one month for free": "Get one month for free",
        "Monthly": "Monthly",
        "59.99 billed annually": "59.99 billed annually",
        "37% off": "37% off",
        "Try free for 7 days": "Try free for 7 days",
        "No I don’t need those feature – continue in free plan.":
            "No I don’t need those feature – continue in free plan.",
      };
}

/*
ADD French language translation after English Text
For example:
"Uploading images...": "TRANSLATION GOES HERE",
*/
class De {
  Map<String, String> get messages => {
        "Uploading images...": "Bilder werden hochgeladen...",
        "Images uploaded successfully!": "Bilder erfolgreich hochgeladen!",
        "Failed to upload images:": "Fehler beim Hochladen der Bilder:",
        "Next": "Weiter",
        "Select at least 1 image": "Wähle mindestens 1 Bild",
        "Skip": "Überspringen",
        "Find like-minded People near you":
            "Finde Menschen mit ähnlichen Interessen in deiner Nähe",
        "Catch Up with other Travelers and Families":
            "Treffe dich mit anderen Reisenden und Familien",
        "Chat with other Travelers around the World":
            "Chatte mit anderen Reisenden aus aller Welt",
        "Discuss important topics in specific Groups":
            "Diskutiere wichtige Themen in spezifischen Gruppen",
        "A View into the Future": "Ein Blick in die Zukunft",
        "Explore the Map and meet with new people and families around you. Filter for age, language, interests, travel-type and more.":
            "Finde auf der Karte Menschen und Familien in deiner Nähe. Filtere nach Alter, Sprache, Interessen oder der Reiseart.",
        "Find new play-buddies for your kids by searching for a specific age.":
            "Finde neue Spielkameraden für deine Kinder, indem du nach einem bestimmten Alter suchst.",
        "Plan your next trip or adventure together or just discuss the latest news.":
            "Plane deine nächste Reise oder dein nächsten Abenteuer zusammen mit anderen und diskutiere die neusten News.",
        "Ask for advice and stay informed in designated public groups for specific topics. Or even create your own group for you and your friends.":
            "Frage nach Rat und bleibe informiert. In spezifischen öffentlichen Gruppen für bestimmte Themen. Oder erstelle sogar eine eigene Gruppe für dich und deine Freunde.",
        "See where other travelers will be in 1 week, 2 weeks or even a month and plan to catch up":
            "Sehe, wo andere Reisende in 1 Woche, 2 Wochen oder sogar in einem Monat sein werden und plant, euch zu treffen.",
        "Change Password": "Passwort ändern",
        "Please type in your email to change your\npassword":
            "Bitte gib deine E-Mail Adresse ein, um dein \nPasswort zu ändern",
        "Enter your email address": "E-Mail Adresse eingeben",
        "Send": "Senden",
        "Forgot Password": "Passwort vergessen",
        "Please type in your email to reset your\npassword":
            "Bitte gib deine E-Mail Adresse ein, um dein Passwort zurückzusetzen",
        "Enter Your Password": "Passwort eingeben",
        "Log In": "Anmelden",
        "OR": "ODER",
        "Forgot password?": "Passwort vergessen?",
        "Don’t have an account?": "Du hast noch kein Konto?",
        "Sign Up": "Registrieren",
        "First name": "Vorname",
        "Last Name": "Nachname",
        "Bio": "Über dich",
        "Select Gender": "Geschlecht auswählen",
        "Date of Birth": "Geburtsdatum",
        "Country of Origin": "Herkunft",
        "Travel Style": "Reiseart",
        "What kind of traveler are you?":
            "Was für ein Art von Reisender bist du?",
        "Select at least 1 kind": "Wähle mindestens 1 Art",
        "Sailor": "Sailor",
        "Backpacker": "Backpacker",
        "Traveling Family": "Reisefamilie",
        "Solo-Traveler": "Solo-Reisender",
        "Camper": "Camper",
        "Digital Nomad": "Digitaler Nomade",
        "Traveling couple": "Reisendes Paar",
        "Confirm Password": "Passwort bestätigen",
        "Already have an account?": "Hast du bereits ein Konto?",
        "Yes, 1 Child": "Ja, 1 Kind",
        "Yes, 2 Children": "Ja, 2 Kinder",
        "Yes, 3 Children": "Ja, 3 Kinder",
        "Yes, 4 Children": "Ja, 4 Kinder",
        "No": "Nein",
        "Adventure (Hiking, Biking, Rafting)":
            "Abenteuer (Wandern, Radfahren, Rafting)",
        "Culture (Museums, Historical Sites)":
            "Kultur (Museen, Historische Stätten)",
        "Relaxation (Beaches, Spas)": "Entspannung (Strände, Spas)",
        "Nature (National Parks, Wildlife)": "Natur (Nationalparks, Wildnis)",
        "Food & Drink (Local Cuisine, Wine Tours)":
            "Essen & Trinken (Lokale Küche, Weintouren)",
        "City Life (Shopping, Nightlife)":
            "Stadt-Leben (Einkaufen, Nachtleben)",
        "Spiritual & Wellness (Retreats, Meditation)":
            "Spirituelles & Wellness (Retreats, Meditation)",
        "Family-Friendly Activities": "Familienfreundliche Aktivitäten",
        "Sports (Skiing, Surfing, Golf)": "Sport (Skifahren, Surfen, Golf)",
        "Technology & Innovation (Visiting Tech Hubs, Conferences)":
            "Technologie & Innovation (Besuch von Tech-Hubs, Konferenzen)",
        "Hotels": "Hotels",
        "Hostels": "Hostels",
        "Luxury Resorts": "Luxus-Resorts",
        "Camping/Outdoor": "Camping/Outdoor",
        "Vacation Rentals (Airbnb, etc.)": "Ferienwohnungen (Airbnb, etc.)",
        "Couchsurfing": "Couchsurfing",
        "Boutique Hotels": "Boutique-Hotels",
        "Doesn't Matter / I'm Open to Anything": "Ich bin offen für alles",
        "Meet with other like-minded travelers":
            "Treffe dich mit anderen Reisenden mit ähnlichen Interessen",
        "Find travel partners": "Finde Reisepartner",
        "Find buddies to play for my kids":
            "Finde Freunde zum Spielen für meine Kinder",
        "Meet other singles (maybe the love of my life)":
            "Treffe andere Singles (möglicherweise die Liebe meines Lebens)",
        "North America": "Nordamerika",
        "Europe": "Europa",
        "Asia": "Asien",
        "South America": "Südamerika",
        "Africa": "Afrika",
        "Oceania": "Ozeanien",
        "Middle East": "Mittlerer Osten",
        "Remote Destinations": "Einsame Orte",
        "English": "Englisch",
        "German": "Deutsch",
        "Spanish": "Spanisch",
        "French": "Französisch",
        "Other": "Andere",
        "back": "zurück",
        "do_you_travel_with_children": "Reist du mit Kindern?",
        "please_enter_the_age_of_the_children":
            "Bitte gib das Alter der Kinder ein",
        "child": "Kind",
        "enter_age_in_numbers": "Gib das Alter in Zahlen ein, z.B. 5",
        "enter_the_year_of_birth": "Gib das Geburtsjahr ein",
        "enter_the_exact_date_of_birth": "Gib das genauen Geburtsdatum ein",
        "or": "oder",
        "next": "Weiter",
        "what_are_your_main_interests":
            "Was sind deine Hauptinteressen beim Reisen?",
        "select_at_least_one_interest": "Wähle mindestens 1 Interesse",
        "What type of accommodation do you prefer?":
            "Welche Art von Unterkunft bevorzugst du?",
        "Select at least 1 Accomodation": "Wähle mindestens 1 Unterkunft",
        "What are you looking for - what\nconnections do you want to\nmake?":
            "Wonach suchst du - Welche Art von Leuten möchtest du kennenlernen?",
        "Select at least 1 Connection":
            "Wähle mindestens 1 Art von Menschen, die du kennenlernen möchtest",
        "Which regions do you most want\nto explore ?":
            "Welche Regionen möchtest du am Liebsten erkunden?",
        "Which languages do you speak?": "Welche Sprachen sprichst du?",
        "Select at least 1 Region": "Wähle mindestens 1 Region",
        "Select at least 1 Language": "Wähle mindestens 1 Sprache",
        "Let‘s get to know you better Help us personalize your experience.":
            "Lass uns dich besser kennenlernen, um die Ergebnisse zu personalisieren.",
        "This will only take a couple of minutes.":
            "Dies dauert nur ein paar Minuten.",
        "Start": "Start",
        "Campers": "Campers",
        "Solo-Travelers": "Solo-Reisender",
        "Traveling families": "Reisende Familien",
        "Backpackers": "Backpacker",
        "Sailors": "Segler",
        "Digital Nomads": "Digitale Nomaden",
        "Find Like-Minded Travelers\nAnd Make New Friends":
            "Finde Reisende wie dich und triff neue Freunde",
        "Connect with fellow adventurers who share your passions, and start exploring the world together!":
            "Vernetze dich mit anderen Abenteurern, die deine Leidenschaften teilen und unternehmt etwas gemeinsam.",
        "Get Started": "Los geht's",
        "Account Linked": "Account verknüpft",
        "instagram": "Instagram",
        "facebook": "Facebook",
        "X": "X",
        "Save": "Speichern",
        "Add Routes": "Reisepläne hinzufügen",
        "Select Date": "Datum auswählen",
        "Select Date Placeholder": "Datum auswählen Platzhalter",
        "Select Country": "Land auswählen",
        "No routes added yet.": "Noch keine Routen eingegeben.",
        "Add Route": "Route hinzufügen",
        "Enable Location Access To Help You Find Local Connections":
            "Aktiviere das Teilen deines Standortes, um Personen um dich herum zu finden",
        "You can allow automatic location sharing":
            "Du kannst die automatische Standortfreigabe aktivieren",
        "Manually set your location within the app at any time":
            "Versetze deinen Standort manuell, jederzeit ",
        "Use My Location": "Nutze meinen Standort",
        "I set my location manually": "Ich lege meinen Standort manuell fest",
        "Male": "Männlich",
        "Female": "Weiblich",
        "1 child": "1 Kind",
        "2 children": "2 Kinder",
        "3 children": "3 Kinder",
        "4 children": "4 Kinder",
        "5 children": "5 Kinder",
        "Filters": "Filter",
        "Interest": "Interessen",
        "Accommodation Prefer": "Bevorzugte Unterkünfte",
        "Looking For": "Auf der Suche nach",
        "Regions to Explore": "Bevorzugte Reiseländer",
        "Language": "Sprache",
        "Kids": "Kinder",
        "Kids Age": "Alter der Kinder",
        "Traveler Age": "Alter",
        "Explore": "Entdecken",
        "Matches": "Matches",
        "Feed": "Feed",
        "Chat": "Chat",
        "Groups": "Gruppen",
        "Profile": "Profil",
        "Membership": "Mitgliedschaft",
        "Settings": "Einstellungen",
        "Log Out": "Ausloggen",
        "Today": "Heute",
        "1 Week": "1 Woche",
        "2 Weeks": "2 Wochen",
        "1 Month": "1 Monat",
        "People": "Personen",
        "Places": "Orte",
        "Search here...": "Suchen...",
        "No Images Available": "Keine Bilder verfügbar",
        "12 Km": "12 Km",
        "Children:": "Kinder:",
        "Next Destination:": "Nächste Ziele:",
        "Interest:": "Interessen:",
        "Info": "Info",
        "Posts": "Posts",
        "Friends": "Freunde",
        "Dev Brick": "Dev Brick",
        "USA": "USA",
        "Kind of traveler i am:": "Reiseart: ",
        "Preffered Accomodation:": "Bevorzugte Unterkunft:",
        "Languages:": "Sprachen:",
        "Preffered Regions:": "Bevorzugte Regionen:",
        "Routes:": "Routen:",
        "Enter Location": "Standort angeben",
        "Add Location": "Standort setzen",
        "My location": "Mein Standort",
        "Subscription": "Abonnement",
        "Location": "Standort",
        "Try": "Probiere",
        "Premium": "Premium",
        "For Free!": "kostenlos!",
        "Get Unlimited Access": "Unbeschränkten Zugriff freischalten",
        "Get one month for free": "Hol' dir einen Monat umsonst",
        "Monthly": "monatlich",
        "59.99 billed annually": "59.99 jährlich",
        "37% off": "37% Rabatt",
        "Try free for 7 days": "7 Tage kostenlos testen",
        "No I don’t need those feature – continue in free plan.":
            "Ich brauche diese Funktionen nicht - ich mache im kostenlosen Plan weiter.",
      };
}
class Es {
  Map<String, String> get messages => {
        "Uploading images...": "Subiendo imágenes...",
        "Images uploaded successfully!": "¡Imágenes subidas con éxito!",
        "Failed to upload images:": "Error al subir imágenes:",
        "Next": "Siguiente",
        "Select at least 1 image": "Selecciona al menos 1 imagen",
        "Skip": "Omitir",
        "Find like-minded People near you":
            "Encuentra personas con intereses similares cerca de ti",
        "Catch Up with other Travelers and Families":
            "Reúnete con otros viajeros y familias",
        "Chat with other Travelers around the World":
            "Chatea con otros viajeros de todo el mundo",
        "Discuss important topics in specific Groups":
            "Discute temas importantes en grupos específicos",
        "A View into the Future": "Una mirada al futuro",
        "Explore the Map and meet with new people and families around you. Filter for age, language, interests, travel-type and more.":
            "Explora el mapa y conoce nuevas personas y familias cerca de ti. Filtra por edad, idioma, intereses, tipo de viaje y más.",
        "Find new play-buddies for your kids by searching for a specific age.":
            "Encuentra nuevos compañeros de juego para tus hijos buscando por edad específica.",
        "Plan your next trip or adventure together or just discuss the latest news.":
            "Planifica tu próximo viaje o aventura juntos o simplemente discute las últimas noticias.",
        "Ask for advice and stay informed in designated public groups for specific topics. Or even create your own group for you and your friends.":
            "Pide consejos y mantente informado en grupos públicos designados para temas específicos. O incluso crea tu propio grupo para ti y tus amigos.",
        "See where other travelers will be in 1 week, 2 weeks or even a month and plan to catch up":
            "Descubre dónde estarán otros viajeros en 1 semana, 2 semanas o incluso un mes y planea encontrarte con ellos.",
        "Change Password": "Cambiar contraseña",
        "Please type in your email to change your\npassword":
            "Por favor, introduce tu correo electrónico \npara cambiar tu contraseña",
        "Enter your email address":
            "Introduce tu dirección de correo electrónico",
        "Send": "Enviar",
        "Forgot Password": "Olvidé mi contraseña",
        "Please type in your email to reset your\npassword":
            "Por favor, introduce tu correo electrónico para restablecer tu contraseña",
        "Enter Your Password": "Introduce tu contraseña",
        "Log In": "Iniciar sesión",
        "OR": "O",
        "Forgot password?": "¿Olvidaste tu contraseña?",
        "Don’t have an account?": "¿No tienes una cuenta?",
        "Sign Up": "Registrarse",
        "First name": "Nombre",
        "Last Name": "Apellido",
        "Bio": "Sobre ti",
        "Select Gender": "Selecciona género",
        "Date of Birth": "Fecha de nacimiento",
        "Country of Origin": "País de origen",
        "Travel Style": "Estilo de viaje",
        "What kind of traveler are you?": "¿Qué tipo de viajero eres?",
        "Select at least 1 kind": "Selecciona al menos 1 tipo",
        "Sailor": "Navegante",
        "Backpacker": "Mochilero",
        "Traveling Family": "Familia viajera",
        "Solo-Traveler": "Viajero solitario",
        "Camper": "Campista",
        "Digital Nomad": "Nómada digital",
        "Traveling couple": "Pareja viajera",
        "Confirm Password": "Confirmar contraseña",
        "Already have an account?": "¿Ya tienes una cuenta?",
        "Yes, 1 Child": "Sí, 1 niño",
        "Yes, 2 Children": "Sí, 2 niños",
        "Yes, 3 Children": "Sí, 3 niños",
        "Yes, 4 Children": "Sí, 4 niños",
        "No": "No",
        "Adventure (Hiking, Biking, Rafting)":
            "Aventura (Senderismo, Ciclismo, Rafting)",
        "Culture (Museums, Historical Sites)":
            "Cultura (Museos, Sitios históricos)",
        "Relaxation (Beaches, Spas)": "Relajación (Playas, Spas)",
        "Nature (National Parks, Wildlife)":
            "Naturaleza (Parques Nacionales, Fauna)",
        "Food & Drink (Local Cuisine, Wine Tours)":
            "Comida y Bebida (Gastronomía local, Tours de vino)",
        "City Life (Shopping, Nightlife)":
            "Vida urbana (Compras, Vida nocturna)",
        "Spiritual & Wellness (Retreats, Meditation)":
            "Espiritualidad y bienestar (Retiros, Meditación)",
        "Family-Friendly Activities": "Actividades familiares",
        "Sports (Skiing, Surfing, Golf)": "Deportes (Esquí, Surf, Golf)",
        "Technology & Innovation (Visiting Tech Hubs, Conferences)":
            "Tecnología e Innovación (Visitas a centros tecnológicos, Conferencias)",
        "Hotels": "Hoteles",
        "Hostels": "Hostales",
        "Luxury Resorts": "Resorts de lujo",
        "Camping/Outdoor": "Camping/Aire libre",
        "Vacation Rentals (Airbnb, etc.)":
            "Alquileres vacacionales (Airbnb, etc.)",
        "Couchsurfing": "Couchsurfing",
        "Boutique Hotels": "Hoteles boutique",
        "Doesn't Matter / I'm Open to Anything":
            "No importa / Estoy abierto a todo",
        "Meet with other like-minded travelers":
            "Conéctate con otros viajeros con intereses similares",
        "Find travel partners": "Encuentra compañeros de viaje",
        "Find buddies to play for my kids":
            "Encuentra amigos para que jueguen con mis hijos",
        "Meet other singles (maybe the love of my life)":
            "Conoce a otros solteros (quizás el amor de tu vida)",
        "North America": "Norteamérica",
        "Europe": "Europa",
        "Asia": "Asia",
        "South America": "Sudamérica",
        "Africa": "África",
        "Oceania": "Oceanía",
        "Middle East": "Oriente Medio",
        "Remote Destinations": "Destinos remotos",
        "English": "Inglés",
        "German": "Alemán",
        "Spanish": "Español",
        "French": "Francés",
        "Other": "Otro",
        "back": "atrás",
        "do_you_travel_with_children": "¿Viajas con niños?",
        "please_enter_the_age_of_the_children":
            "Por favor, introduce la edad de los niños",
        "child": "Niño",
        "enter_age_in_numbers": "Introduce la edad en números, por ejemplo, 5",
        "enter_the_year_of_birth": "Introduce el año de nacimiento",
        "enter_the_exact_date_of_birth":
            "Introduce la fecha exacta de nacimiento",
        "or": "o",
        "next": "Siguiente",
        "what_are_your_main_interests":
            "¿Cuáles son tus principales intereses al viajar?",
        "Select at least 1 interest": "Selecciona al menos 1 interés",
        "What type of accommodation do you prefer?":
            "¿Qué tipo de alojamiento prefieres?",
        "Select at least 1 Accomodation":
            "Selecciona al menos 1 tipo de alojamiento",
        "What are you looking for - what\nconnections do you want to\nmake?":
            "¿Qué buscas? ¿Qué tipo de conexiones quieres hacer?",
        "Select at least 1 Connection":
            "Selecciona al menos 1 tipo de conexión",
        "Which regions do you most want\nto explore ?":
            "¿Qué regiones te gustaría explorar?",
        "Which languages do you speak?": "¿Qué idiomas hablas?",
        "Select at least 1 Region": "Selecciona al menos 1 región",
        "Select at least 1 Language": "Selecciona al menos 1 idioma",
        "Get Started": "Empezar",
        "Save": "Guardar",
        "Add Routes": "Añadir rutas",
        "Subscription": "Suscripción",
        "Location": "Ubicación",
        "Premium": "Premium",
        "Get Unlimited Access": "Obtén acceso ilimitado",
        "Get one month for free": "Consigue un mes gratis"
      };
}
