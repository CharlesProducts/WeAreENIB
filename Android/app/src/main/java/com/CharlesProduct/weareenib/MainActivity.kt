package com.CharlesProduct.weareenib

import android.os.Bundle
import androidx.activity.ComponentActivity
import androidx.activity.compose.setContent
import androidx.activity.viewModels
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.material3.Surface
import androidx.compose.runtime.Composable
import androidx.compose.runtime.collectAsState
import androidx.compose.runtime.getValue
import androidx.compose.ui.Modifier
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.tooling.preview.Preview
import androidx.lifecycle.ViewModel
import androidx.lifecycle.ViewModelProvider
import androidx.navigation.compose.NavHost
import androidx.navigation.compose.composable
import androidx.navigation.compose.rememberNavController
import androidx.room.Room
import com.CharlesProduct.weareenib.model.MainPageModel
import com.CharlesProduct.weareenib.model.people.PeopleList
import com.CharlesProduct.weareenib.model.people.Person
import com.CharlesProduct.weareenib.model.scan.IdScannedDatabase
import com.CharlesProduct.weareenib.model.scan.IdScannedState
import com.CharlesProduct.weareenib.ui.theme.WeAreEnibTheme
import com.CharlesProduct.weareenib.view.MainPageScreen
import com.CharlesProduct.weareenib.view.PeopleInformationScreen

class MainActivity : ComponentActivity() {

    private val db by lazy {
        Room.databaseBuilder(
            applicationContext,
            IdScannedDatabase::class.java,
            name = "idscanned.db"
        ).build()
    }
    private val viewModel by viewModels<MainPageModel>(
        factoryProducer = {
            object : ViewModelProvider.Factory {
                override fun <T : ViewModel> create(modelClass: Class<T>): T {
                    return MainPageModel(db.dao) as T
                }
            }
        }
    )

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        setContent {
            WeAreEnibTheme {
                // A surface container using the 'background' color from the theme
                Surface(
                    modifier = Modifier.fillMaxSize(),
                    color = Color.White
                ) {
                    val navController = rememberNavController()
                    NavHost(navController, startDestination = "MainPage") {
                        composable(route = "MainPage") {
                            val state by viewModel.state.collectAsState()
                            MainPageScreen(
                                navController,
                                state = state,
                                onEvent = viewModel::onEvent
                            )
                        }

                        composable(route = "PeopleInformation/{personId}/{firstName}") {stackEntry ->
                            val state by viewModel.state.collectAsState()
                            val personId = stackEntry.arguments?.getString("personId")
                            val foundPerson = PeopleList.filter { it.id == personId }
                            if (foundPerson.count() == 1) {
                                PeopleInformationScreen(navController, foundPerson[0], state, viewModel::onEvent)
                            } else if (foundPerson.count() > 1) {
                                val personFirstName = stackEntry.arguments?.getString("firstName")
                                val foundPerson2 = PeopleList.find { it.id == personId && it.firstName == personFirstName}
                                if (foundPerson2 != null) {
                                    PeopleInformationScreen(
                                        navController,
                                        foundPerson2,
                                        state,
                                        viewModel::onEvent
                                    )
                                }
                            } else {
                                val defaultPerson = Person(
                                    id = "xxxxxxx", profilePicture = R.drawable.profile_picture_missing, poster = R.drawable.poster_missing,
                                    firstName = "xxxxxxx", name = "XXXXXX", department = "xxxxxxxxxxxxx",
                                    jobName = "xxxxxxxxxx", location = "X000", seniority = "X",
                                    quote = "Bla bla bla bla bla bla bla bla bla bla bla bla bla bla bla bla bla bla bla bla bla "
                                )

                                PeopleInformationScreen(navController, defaultPerson, state, viewModel::onEvent)
                            }
                        }
                    }
                }
            }
        }
    }
}


@Preview(showBackground = true)
@Composable
fun GreetingPreview() {
    WeAreEnibTheme {
        val navController = rememberNavController()
        MainPageScreen(navController, state = IdScannedState()) {}
    }
}











