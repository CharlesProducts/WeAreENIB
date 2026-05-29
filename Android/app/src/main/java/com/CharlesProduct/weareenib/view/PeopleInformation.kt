package com.CharlesProduct.weareenib.view

import android.content.Context
import androidx.compose.foundation.Image
import androidx.compose.foundation.background
import androidx.compose.foundation.clickable
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.BoxWithConstraints
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.aspectRatio
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.offset
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.size
import androidx.compose.foundation.layout.width
import androidx.compose.foundation.lazy.LazyColumn
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.filled.ArrowBack
import androidx.compose.material3.Button
import androidx.compose.material3.HorizontalDivider
import androidx.compose.material3.Icon
import androidx.compose.material3.IconButton
import androidx.compose.material3.Surface
import androidx.compose.material3.Text
import androidx.compose.material3.TextField
import androidx.compose.runtime.Composable
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.runtime.MutableState
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.blur
import androidx.compose.ui.draw.clip
import androidx.compose.ui.draw.shadow
import androidx.compose.ui.geometry.Offset
import androidx.compose.ui.graphics.Brush
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.graphics.graphicsLayer
import androidx.compose.ui.layout.ContentScale
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.res.painterResource
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.text.style.TextAlign
import androidx.compose.ui.unit.Dp
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import androidx.compose.ui.window.Dialog
import androidx.compose.ui.window.DialogProperties
import androidx.navigation.NavController
import coil.compose.rememberImagePainter
import com.CharlesProduct.weareenib.R
import com.CharlesProduct.weareenib.model.FireDataManager
import com.CharlesProduct.weareenib.model.getUserFinished
import com.CharlesProduct.weareenib.model.people.PeopleList
import com.CharlesProduct.weareenib.model.people.Person
import com.CharlesProduct.weareenib.model.scan.IdScannedEvent
import com.CharlesProduct.weareenib.model.scan.IdScannedState
import com.CharlesProduct.weareenib.model.setUserFinished
import com.CharlesProduct.weareenib.ui.theme.BlackApp
import com.CharlesProduct.weareenib.ui.theme.BlueApp
import com.CharlesProduct.weareenib.ui.theme.OrangeApp
import com.CharlesProduct.weareenib.ui.theme.PinkApp
import com.CharlesProduct.weareenib.ui.theme.RedApp
import com.CharlesProduct.weareenib.ui.theme.appFont

fun checkIsUserFoundEveryBody(state: IdScannedState, userFinished: Boolean, showAlert: MutableState<Boolean>) {
    val idScannedList = state.idScannedList.map { it.id }.toSet()
    val idPeopleList = PeopleList.map { it.id }.toSet()

    if ((idPeopleList.all { idScannedList.contains(it) } && !userFinished) ) {
        showAlert.value = true
    }
}

@Composable
fun PeopleInformationScreen(
    navController: NavController,
    person: Person,
    state: IdScannedState,
    onEvent: (IdScannedEvent) -> Unit
) {
    val context = LocalContext.current
    var userFinished by remember { mutableStateOf(context.getUserFinished()) }
    var showPoster by remember { mutableStateOf(false) }
    val showAlertView = remember { mutableStateOf(false) }

    LaunchedEffect(Unit) {
        checkIsUserFoundEveryBody(state, userFinished, showAlertView)
    }

    val blurRadius = if (userFinished) 3f else 0f
    Box (
        modifier = Modifier
            .fillMaxSize()
            .graphicsLayer {
                shadowElevation = blurRadius
            },
    ) {
        LazyColumn(
            modifier = Modifier.fillMaxSize(),
            horizontalAlignment = Alignment.CenterHorizontally,
            verticalArrangement = Arrangement.Top
        ) {
            item {
                Box(
                    modifier = Modifier.padding(bottom = 20.dp)
                ) {
                    PosterView(person = person)

                    Header(
                        onBackClicked = { navController.navigateUp() },
                        onEyeClicked = { showPoster = true }
                    )
                }
            }

            item {
                Column(
                    modifier = Modifier
                        .fillMaxWidth()
                        .padding(horizontal = 16.dp)
                        .padding(bottom = 50.dp),
                    horizontalAlignment = Alignment.CenterHorizontally,
                    verticalArrangement = Arrangement.spacedBy(15.dp)
                ) {
                    Text(
                        text = "${person.firstName} ${person.name}",
                        fontFamily = appFont,
                        fontSize = 36.sp,
                        textAlign = TextAlign.Center,
                        lineHeight = 38.sp
                    )

                    if (person.jobName != "") {
                        JobInformation(person = person)
                    }

                    BoxWithConstraints(
                        modifier = Modifier.fillMaxWidth()
                    ) {
                        var width = this.maxWidth

                        Row(
                            modifier = Modifier.fillMaxWidth(),
                            horizontalArrangement = Arrangement.SpaceBetween
                        ) {
                            if (person.seniority != "") {
                                Seniority(person = person, width)
                            }

                            if (person.location != "") {
                                Location(person = person, width)
                            }
                        }
                    }

                    if (person.department != "") {
                        Department(person = person)
                    }

                    if (person.quote != "") {
                        Quote(person = person)
                    }
                }
            }

        }

        if (showAlertView.value) {
            Column (
                modifier = Modifier.fillMaxSize(),
                verticalArrangement = Arrangement.Center
            ) {
                InputView(context = context, showAlertView = showAlertView)
            }
        }
    }

    FullScreenImageDialog(
        showDialog = showPoster,
        onDismiss = { showPoster = false },
        image = person.poster
    )
}

@Composable
fun FullScreenImageDialog(showDialog: Boolean, onDismiss: () -> Unit, image: Int) {
    if (showDialog) {
        Dialog(
            onDismissRequest = onDismiss,
            properties = DialogProperties(
                usePlatformDefaultWidth = false
            )
        ) {
            // Surface pour le fond du dialogue
            Surface(
                color = Color.Transparent,
                modifier = Modifier
                    .fillMaxSize()
                    .clickable(onClick = onDismiss)
            ) {
                // Box pour centrer l'image
                Box(contentAlignment = Alignment.Center) {
                    WhollPosterImageItem(image = image)
                }
            }
        }
    }
}

@Composable
fun Header(onBackClicked: () -> Unit, onEyeClicked: () -> Unit) {

    Row(
        modifier = Modifier
            .padding(16.dp)
            .fillMaxWidth(),
        horizontalArrangement = Arrangement.SpaceBetween,
    ) {
        IconButton(onClick = { onBackClicked() }) {
            Icon(Icons.Default.ArrowBack, contentDescription = "Back", tint = Color.White, modifier = Modifier.size(40.dp))
        }

        IconButton(onClick = { onEyeClicked() }) {
            Icon(painter = painterResource(id = R.drawable.eye), contentDescription = "View Poster", tint = Color.White, modifier = Modifier.size(40.dp))
        }
    }
}

@Composable
fun PosterImageItem(image: Int) {
    val painter = rememberImagePainter(
        data = image
    )

    Image(
        painter = painter,
        contentDescription = null,
        modifier = Modifier
            .fillMaxWidth()
            .height(280.dp)
            .clip(RoundedCornerShape(bottomStart = 20.dp, bottomEnd = 20.dp))
            .blur(5.dp)
            .padding(bottom = 5.dp),
        contentScale = ContentScale.Crop
    )
}

@Composable
fun ProfileImageItem(image: Int) {
    val painter = rememberImagePainter(
        data = image
    )

    Image(
        painter = painter,
        contentDescription = null,
        modifier = Modifier
            .padding(bottom = 50.dp)
            .size(150.dp)
            .clip(RoundedCornerShape(20.dp))
            //.align(Alignment.BottomStart)
            .aspectRatio(1f)
            .shadow(20.dp),
        contentScale = ContentScale.Crop
    )
}

@Composable
fun WhollPosterImageItem(image: Int) {
    val painter = rememberImagePainter(
        data = image
    )

    Image(
        painter = painter,
        contentDescription = null,
        modifier = Modifier
            .fillMaxSize()
            .padding(horizontal = 30.dp),
        contentScale = ContentScale.Fit
    )
}

@Composable
fun PosterView(person: Person) {

    val profilePainter = rememberImagePainter(
        data = person.profilePicture
    )

    val PosterPainter = rememberImagePainter(
        data = person.poster
    )

    Box(
        modifier = Modifier
            .fillMaxWidth()
            .background(BlackApp, RoundedCornerShape(bottomStart = 20.dp, bottomEnd = 20.dp))


    ) {
        Image(
            painter = PosterPainter,
            contentDescription = null,
            modifier = Modifier
                .fillMaxWidth()
                .height(280.dp)
                .clip(RoundedCornerShape(bottomStart = 20.dp, bottomEnd = 20.dp))
                .blur(5.dp)
                .padding(bottom = 5.dp),
            contentScale = ContentScale.Crop
        )

        Image(
            painter = profilePainter,
            contentDescription = null,
            modifier = Modifier
                .padding(bottom = 50.dp)
                .size(150.dp)
                .clip(RoundedCornerShape(20.dp))
                .align(Alignment.BottomCenter)
                .aspectRatio(1f)
                .shadow(20.dp),
            contentScale = ContentScale.Crop
        )
    }
}

@Composable
fun JobInformation(person: Person) {
    Box(
        contentAlignment = Alignment.Center,
        modifier = Modifier
            .background(color = Color.Transparent, shape = RoundedCornerShape(20.dp))
    ) {
        Image(
            painter = painterResource(id = R.drawable.bandeau),
            contentDescription = null,
            modifier = Modifier
                .matchParentSize()
                .clip(RoundedCornerShape(20.dp)),
            contentScale = ContentScale.Crop
        )
        Text(
            text = person.jobName,
            color = Color.White,
            fontSize = 18.sp,
            fontFamily = appFont,
            textAlign = TextAlign.Center,
            modifier = Modifier.padding(horizontal = 10.dp, vertical = 5.dp)

        )
    }
}

@Composable
fun Seniority(person: Person, width: Dp) {
    var widthScale = 0.48f
    if (person.seniority == "" || person.location == "") {
        widthScale = 2f
    }
    Box(
        modifier = Modifier
            .height(75.dp)
            .width(width * widthScale)
            .clip(RoundedCornerShape(15.dp))
            .background(BlueApp)
            .padding(horizontal = 10.dp, vertical = 5.dp),
        contentAlignment = Alignment.Center
    ) {
        Row(
            verticalAlignment = Alignment.CenterVertically,
            modifier = Modifier.fillMaxSize(),
            horizontalArrangement = Arrangement.Center
        ) {

            Image(
                painter = painterResource(id = R.drawable.schedule),
                contentDescription = null,
                modifier = Modifier.size(50.dp)
            )


            if (person.seniority.count() >= 2) {
                Text(
                    text = person.seniority,
                    fontSize = 30.sp,
                    fontFamily = appFont,
                    color = BlackApp,
                    modifier = Modifier.padding(end = 5.dp)
                )
            } else {
                Text(
                    text = person.seniority,
                    fontSize = 60.sp,
                    fontFamily = appFont,
                    color = BlackApp,
                    modifier = Modifier.padding(end = 5.dp)
                )
            }

            Column(
                verticalArrangement = Arrangement.spacedBy((-4).dp)
            ) {
                Text("A", fontSize = 20.sp, fontFamily = appFont, color = BlackApp)
                Text("N", fontSize = 20.sp, fontFamily = appFont, color = BlackApp)
                Text("S", fontSize = 20.sp, fontFamily = appFont, color = BlackApp)
            }
        }
    }
}

@Composable
fun Location(person: Person, width: Dp) {
    var widthScale = 0.48f
    if (person.seniority == "" || person.location == "") {
        widthScale = 2f
    }

    Box(
        modifier = Modifier
            .background(RedApp, RoundedCornerShape(15.dp))
            .height(75.dp)
            .width(width * widthScale)
            .fillMaxWidth(),
        contentAlignment = Alignment.Center
    ) {
        Row(
            verticalAlignment = Alignment.CenterVertically,
            modifier = Modifier.padding(horizontal = 16.dp)
        ) {
            Text(
                text = person.location.dropLast(person.location.count()-1),
                color = BlackApp,
                fontSize = 48.sp,
                fontFamily = appFont
            )
            Text(
                text = person.location.drop(1),
                color = BlackApp,
                fontSize = 24.sp,
                fontFamily = appFont,
                modifier = Modifier.offset(y = 8.dp)
            )

            if (person.seniority != "") {
                Spacer(modifier = Modifier.weight(1f))
            }

            Icon(
                painter = painterResource(id = R.drawable.location),
                contentDescription = null,
                modifier = Modifier.size(44.dp)
            )
        }
    }
}

@Composable
fun Department(person: Person) {
    Box(
        modifier = Modifier
            .background(color = OrangeApp, shape = RoundedCornerShape(15.dp))
            .padding(horizontal = 15.dp, vertical = 5.dp)
    ) {
        Row(
            modifier = Modifier.fillMaxSize(),
            verticalAlignment = Alignment.CenterVertically,
            horizontalArrangement = Arrangement.Start
        ) {
            Image(
                painter = painterResource(id = R.drawable.job),
                contentDescription = null,
                modifier = Modifier
                    .size(55.dp)
            )

            Spacer(modifier = Modifier.width(8.dp))

            Column (
                modifier = Modifier
                    .padding(start = 5.dp)
                    .weight(3f),
                verticalArrangement = Arrangement.Center
            ) {
                Text(
                    text = "Service",
                    fontSize = 27.sp,
                    fontFamily = appFont,
                    color = BlackApp
                )
                Text(
                    text = person.department,
                    fontSize = 16.sp,
                    fontFamily = appFont,
                    color = BlackApp,
                )
            }
        }
    }
}

@Composable
fun Quote(person: Person) {
    Box(
        modifier = Modifier
            .background(color = PinkApp, shape = RoundedCornerShape(15.dp)) // App_pink
            .padding(horizontal = 15.dp, vertical = 5.dp)
    ) {
        Image(
            painter = painterResource(id = R.drawable.quote), // Assurez-vous d'avoir une ressource correspondante
            contentDescription = null,
            modifier = Modifier
                .align(Alignment.TopStart)
                .size(33.dp)
                .graphicsLayer {
                    scaleX = -1f
                },
            contentScale = ContentScale.Fit
        )

        // Closing quote image
        Image(
            painter = painterResource(id = R.drawable.quote), // Assurez-vous d'avoir une ressource correspondante
            contentDescription = null,
            modifier = Modifier
                .align(Alignment.BottomEnd)
                .size(33.dp),
            contentScale = ContentScale.Fit
        )

        // Quote text
        Text(
            text = "        ${person.quote}        ",
            color = Color.White,
            fontSize = 15.sp,
            fontFamily = appFont,
            lineHeight = 17.sp,
            modifier = Modifier
                .align(Alignment.Center)
                .padding(vertical = 8.dp)
        )
    }
}

@Composable
fun InputView(
    context: Context,
    showAlertView: MutableState<Boolean>,
) {
    val pseudo = remember { mutableStateOf("") }
    Column(
        verticalArrangement = Arrangement.spacedBy(20.dp),
        horizontalAlignment = Alignment.CenterHorizontally,
        modifier = Modifier
            .padding(16.dp)
            .background(
                brush = Brush.linearGradient(
                    colors = listOf(RedApp, PinkApp, OrangeApp, BlueApp, BlueApp),
                    start = Offset(0f, 0f),
                    end = Offset(1000f, 1000f)
                ),
                shape = RoundedCornerShape(20.dp)
            )
            .padding(16.dp)
    ) {
        Text(
            text = "Félicitation",
            fontSize = 25.sp,
            textAlign = TextAlign.Center,
            fontFamily = appFont,
            color = Color.White,
            modifier = Modifier.fillMaxWidth()
        )

        Text(
            text = "Vous avez trouvé toutes les affiches !",
            fontWeight = FontWeight.Bold,
            fontSize = 18.sp,
            textAlign = TextAlign.Center,
            color = Color.White,
            modifier = Modifier.fillMaxWidth()
        )

        HorizontalDivider()

        Text(
            text = "Entrez votre nom et prénom pour tenter de gagner une récompense !!",
            fontWeight = FontWeight.Medium,
            fontSize = 18.sp,
            textAlign = TextAlign.Center,
            color = Color.White,
            modifier = Modifier.fillMaxWidth()
        )

        TextField(
            value = pseudo.value,
            onValueChange = { value -> pseudo.value = value},
            label = { Text("Nom et Prénom") },
            modifier = Modifier
                .fillMaxWidth()
                .padding(horizontal = 16.dp)
                .padding(10.dp)
        )

        Row(
            modifier = Modifier
                .fillMaxWidth()
                .padding(vertical = 10.dp),
            horizontalArrangement = Arrangement.Center
        ) {
            Button(
                onClick = {
                    FireDataManager.shared.userAsFoundEverybody(pseudo.value)
                    context.setUserFinished()
                    showAlertView.value = false
                },
                modifier = Modifier.padding(horizontal = 16.dp),
                enabled = pseudo.value.isNotEmpty()
            ) {
                Text("Valider")
            }
        }
    }
}





