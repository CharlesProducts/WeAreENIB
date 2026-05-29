package com.CharlesProduct.weareenib.view

import androidx.compose.foundation.Image
import androidx.compose.foundation.background
import androidx.compose.foundation.clickable
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.BoxWithConstraints
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.size
import androidx.compose.foundation.layout.width
import androidx.compose.foundation.lazy.LazyColumn
import androidx.compose.foundation.lazy.itemsIndexed
import androidx.compose.foundation.lazy.rememberLazyListState
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.material3.FloatingActionButton
import androidx.compose.material3.Icon
import androidx.compose.material3.Scaffold
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.clip
import androidx.compose.ui.draw.scale
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.layout.ContentScale
import androidx.compose.ui.res.painterResource
import androidx.compose.ui.unit.Dp
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import androidx.navigation.NavController
import coil.compose.rememberImagePainter
import com.CharlesProduct.weareenib.R
import com.CharlesProduct.weareenib.model.people.PeopleList
import com.CharlesProduct.weareenib.model.people.Person
import com.CharlesProduct.weareenib.model.scan.IdScanned
import com.CharlesProduct.weareenib.model.scan.IdScannedEvent
import com.CharlesProduct.weareenib.model.scan.IdScannedState
import com.CharlesProduct.weareenib.ui.theme.BlackApp
import com.CharlesProduct.weareenib.ui.theme.BlueApp
import com.CharlesProduct.weareenib.ui.theme.OrangeApp
import com.CharlesProduct.weareenib.ui.theme.PinkApp
import com.CharlesProduct.weareenib.ui.theme.RedApp
import com.CharlesProduct.weareenib.ui.theme.appFont

//val idScanned = listOf("test1", "test3", "test4", "test10")

//MARK: Functions
fun getStringIds(idScannedList: List<IdScanned>) : List<String> {
    return idScannedList.map { it.id }
}

fun getPeopleListSorted(peopleList: List<Person>, idScanned: List<String>): List<List<Person>> {
    // Trier par id découvert et département
    val (personsInIds, personsNotInIds) = peopleList.partition { idScanned.contains(it.id) }
    val sortedListById = personsInIds + personsNotInIds
    val sortedList = sortedListById.sortedBy { it.department }

    // Grouper par département et convertir en liste de listes
    return sortedList.groupBy { it.department }.values.toList()
}

fun getColorFromIndex(index: Int): Color {
    return when (index % 4) {
        0 -> PinkApp
        1 -> RedApp
        2 -> OrangeApp
        3 -> BlueApp
        else -> BlackApp
    }
}

@Composable
fun MainPageScreen(
    navController: NavController,
    state: IdScannedState,
    onEvent:(IdScannedEvent) -> Unit
) {
    Scaffold (
        floatingActionButton = {
            FloatingActionButton(onClick = {
                onEvent(IdScannedEvent.ShowDialog)
            }) {
                Icon(painter = painterResource(id = R.drawable.qrcode), contentDescription = null, tint = BlackApp, modifier = Modifier.size(40.dp))
            }
        },
        containerColor = Color.White
    ) { padding ->

        val peopleListSorted = getPeopleListSorted(PeopleList, getStringIds(state.idScannedList))
        val listState = rememberLazyListState()

        if (state.isScanning) {
            QrScannerDialog(navController, state, onEvent)
        }

        LazyColumn (
            state= listState,
            modifier = Modifier
                .fillMaxSize()
                //.verticalScroll(scrollState)
                .padding(padding)
                .padding(horizontal = 16.dp),
            horizontalAlignment = Alignment.Start,
            verticalArrangement = Arrangement.spacedBy(16.dp),
        ) {

            item {
                Spacer(modifier = Modifier.padding(top = 8.dp))
            }

            item {
                Header()
            }

            /*
            item {
                Button(modifier = Modifier.padding(16.dp), onClick = {
                    for (idScanned in state.idScannedList) {
                        onEvent(IdScannedEvent.DeleteIdScanned(idScanned))
                    }
                })
                     {
                    Text("Delete all the data")
                }
            }
             */

            // peopleListSorted.forEachIndexed { index, personList ->
            itemsIndexed(peopleListSorted) { index, personList ->
                val color = getColorFromIndex(index)

                Column (
                    modifier = Modifier
                        .background(color, RoundedCornerShape(15.dp))
                        .fillMaxWidth()
                        .padding(16.dp)
                ) {
                        Text(
                            text = personList.firstOrNull()?.department ?: "",
                            fontFamily = appFont,
                            fontSize = 20.sp,
                            color = BlackApp,
                        )

                        for ((personIndex, person) in personList.withIndex()) {
                            if (personIndex % 2 == 0) {
                                if (personList.count() >= personIndex + 2) {
                                    BoxWithConstraints(
                                        modifier = Modifier
                                            .fillMaxWidth()
                                    ) {
                                        val boxWidth = this.maxWidth
                                        Row(
                                            modifier = Modifier
                                                .fillMaxWidth()
                                                .padding(top = 10.dp),
                                            horizontalArrangement = Arrangement.SpaceBetween,
                                        ) {
                                            ShowPerson(
                                                personList[personIndex],
                                                boxWidth,
                                                navController,
                                                getStringIds(state.idScannedList)
                                            )
                                            ShowPerson(
                                                personList[personIndex + 1],
                                                boxWidth,
                                                navController,
                                                getStringIds(state.idScannedList)
                                            )
                                        }

                                    }
                                } else {
                                    BoxWithConstraints(
                                        modifier = Modifier
                                            .fillMaxWidth()
                                            .padding(top = 10.dp)
                                    ) {
                                        val boxWidth = this.maxWidth
                                        Row(
                                            modifier = Modifier
                                                .fillMaxWidth()
                                                .padding(top = 10.dp),
                                            horizontalArrangement = Arrangement.SpaceBetween,
                                        ) {
                                            ShowPerson(
                                                personList[personIndex],
                                                boxWidth,
                                                navController,
                                                getStringIds(state.idScannedList)
                                            )
                                        }
                                    }
                                }
                            }
                        }
                    }

                }


            item {
                Spacer(modifier = Modifier.padding(bottom = 70.dp))
            }
        }
    }
}

@Composable
fun Header() {
    Column(
        modifier = Modifier.padding(bottom = 16.dp),
        horizontalAlignment = Alignment.CenterHorizontally,
        verticalArrangement = Arrangement.spacedBy(0.dp)
    ) {
        Text(
            "NOUS SOMMES l'",
            modifier = Modifier,
            fontFamily = appFont,
            fontSize = 27.sp,
            color = BlackApp
        )

        Image(
            painter = painterResource(id = R.drawable.logo),
            modifier = Modifier
                .fillMaxSize()
                .height(110.dp)
                .scale(1f),
            contentScale = ContentScale.Fit,
            contentDescription = null
        )
    }
}

@Composable
fun ImageItem(image: Int) {
    val painter = rememberImagePainter(
        data = image 
    )

    Image(
        painter = painter,
        contentDescription = null,
        contentScale = ContentScale.Crop,
    )
}

@Composable
fun ShowPerson(person: Person, width: Dp, navController: NavController, idScanned: List<String>) {
    if (idScanned.contains(person.id) || false) {
        Column(
            horizontalAlignment = Alignment.CenterHorizontally,
            modifier = Modifier
                .width((width * 0.46f))
                .clickable {
                    navController.navigate("PeopleInformation/${person.id}/${person.firstName}")
                },
        ) {
            Box(
                modifier = Modifier
                    .height(140.dp)
                    .clip(RoundedCornerShape(10.dp))
                    .background(Color.Gray)
            ) {
                ImageItem(image = person.profilePicture)
            }
            Text(
                text = person.firstName,
                color = Color.White,
                fontFamily = appFont,
                fontSize = 20.sp,
                modifier = Modifier.padding(top = 8.dp)
            )
        }
    } else {
        Column (
            horizontalAlignment = Alignment.CenterHorizontally,
            modifier = Modifier.width((width * 0.46f))
        ) {
            Box(
                modifier = Modifier
                    .height(140.dp)
                    .width(width / 2)
                    .background(BlackApp, shape = RoundedCornerShape(25.dp))
            ) {
                Box (
                    modifier = Modifier.fillMaxSize(),
                    contentAlignment = Alignment.Center
                ) {
                    Text(
                        text = "?",
                        fontSize = 60.sp,
                        fontFamily = appFont,
                        color = Color.White,
                    )
                }
            }
            Text(
                text = "? ? ?",
                fontSize = 20.sp,
                fontFamily = appFont,
                color = BlackApp,
                modifier = Modifier.padding(top = 8.dp)
            )
        }
    }
}














