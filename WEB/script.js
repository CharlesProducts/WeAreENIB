document.addEventListener('DOMContentLoaded', function() {
    var androidButton = document.getElementById('android-button');
    var iosButton = document.getElementById('ios-button');
    var instructionsOverlay = document.getElementById('instructions-overlay');
    var instructionsContent = document.getElementById('instructions');
    var closeButton = document.getElementById('close-button');

    androidButton.addEventListener('click', function() {
        instructionsContent.innerHTML = `
            <p><strong>Étape 1</strong><br>Téléchargez l'application Android : <a href='https://www.dropbox.com/scl/fi/1oqz08524owmreob53uh7/Nous_sommes_l_ENIB.apk?rlkey=7q1pjkolbk0jb030fa4v9kenm&st=b6zdj0uz&dl=1' style='color: #D25029;'>Fichier</a></p>
            <p><strong>Étape 2</strong><br>Ouvrez le fichier téléchargé et suivez les instructions pour installer</p>
            <p>Vous pourriez voir un message d'avertissement indiquant que le fichier peut être malveillant. Ne vous inquiétez pas, c'est une précaution standard pour toutes les applications non téléchargées depuis le Play Store.</p>
        `;
        instructionsOverlay.style.display = 'flex';
    });

    iosButton.addEventListener('click', function() {
        instructionsContent.innerHTML = `
            <p><strong>Prérequis</strong><br>Vous aurez besoin de l'application  <a href='https://apps.apple.com/fr/app/testflight/id899247664?l=fr-FR' style='color: #D25029;' target="_blank">TestFlight</a> d'Apple.</p>
            <p><strong>Étape 1</strong><br>Cliquez sur le <a href='https://testflight.apple.com/join/5VTdD8SV' style='color: #D25029;' target="_blank">lien</a> et appuyez sur "Commencez les tests"</p>
            <p><strong>Étape 2</strong><br>Acceptez l'invitation et installer l'application</p>
        `;
        instructionsOverlay.style.display = 'flex';
    });

    closeButton.addEventListener('click', function() {
        instructionsOverlay.style.display = 'none';
    });
});
