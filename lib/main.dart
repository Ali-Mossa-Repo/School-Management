import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:new_team_project/dependencies/local_depedencies.dart';
import 'package:new_team_project/local/local_list.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import './library/all_pages_controllers.dart';

SharedPreferences? mainShared;
void main() async {
  WidgetsBinding widgetsBinding = WidgetsFlutterBinding.ensureInitialized();
  FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);
  mainShared = await SharedPreferences.getInstance();
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  var language;
  var x = mainShared!.getString('language');
  @override
  void initState() {
    super.initState();

    language = x == null ? Get.deviceLocale : Locale(x!);
  }

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      translations: LocalList(),
      locale: language,
      debugShowCheckedModeBanner: false,
      transitionDuration: const Duration(seconds: 1),
      defaultTransition: Transition.cupertinoDialog,
      theme: ThemeData(
        fontFamily: 'new_project_font',
        primarySwatch: Colors.deepOrange,
      ),
      getPages: [
        GetPage(
          name: '/',
          page: () => FirstLoginPage(),
          binding: LoginDependencies(),
          middlewares: [LoginMiddlware()],
        ),
        GetPage(
          name: '/second_login_page',
          page: () => SecondLoginPage(),
          binding: LoginDependencies(),
        ),
        GetPage(
          name: '/student_home_page',
          page: () => StudentHomePage(),
          binding: HomeDependencies(),
        ),
        GetPage(
          name: '/teacher_home_page',
          page: () => TeacherHomePage(),
          binding: HomeDependencies(),
        ),
        GetPage(
          name: '/parent_home_page',
          page: () => ParentHomePage(),
          binding: HomeDependencies(),
        ),
        GetPage(
          name: '/news_page',
          page: () => NewsPage(),
          binding: HomeDependencies(),
        ),
        GetPage(
          name: '/profile_page',
          page: () => ProfilePage(),
        ),
        GetPage(
          name: '/setting_page',
          page: () => SettingPage(),
          binding: SettingDependencies(),
        ),
        GetPage(
          name: '/change_language',
          page: () => ChangeLanguagePage(),
          binding: LocalDependencies(),
        ),
        GetPage(
          name: '/contact_us_page',
          page: () => ContactUs(),
          binding: ContactUsDependencies(),
        ),
        GetPage(
          name: '/about_us_page',
          page: () => AboutUs(),
        ),
        GetPage(
          name: '/courses_page',
          page: () => CoursesPage(),
          binding: SubjectsDependencies(),
        ),
        GetPage(
          name: '/scientific_page',
          page: () => ScientificPage(),
          binding: SubjectsDependencies(),
        ),
        GetPage(
          name: '/math_page',
          page: () => MathPage(),
          binding: SubjectsDependencies(),
        ),
        GetPage(
          name: '/literature_page',
          page: () => LiteraturePage(),
          binding: SubjectsDependencies(),
        ),
        GetPage(
          name: '/art_page',
          page: () => ArtPage(),
          binding: SubjectsDependencies(),
        ),
        GetPage(
          name: '/language_page',
          page: () => LanguagePage(),
          binding: SubjectsDependencies(),
        ),
        GetPage(
          name: '/results_page',
          page: () => ResultsPage(),
          binding: InformationsDependencies(),
        ),
        GetPage(
          name: '/results_details_page',
          page: () => ResultsDetailsPage(),
          binding: InformationsDependencies(),
        ),
        GetPage(
          name: '/schedule_page',
          page: () => SchedulePage(),
          binding: InformationsDependencies(),
        ),
        GetPage(
          name: '/teacher_schedule_page',
          page: () => TeacherSchedulePage(),
          binding: InformationsDependencies(),
        ),
        GetPage(
          name: '/library_page',
          page: () => LibraryPage(),
          binding: InformationsDependencies(),
        ),
        GetPage(
          name: '/curriculum_page',
          page: () => CurriculumPage(),
          binding: InformationsDependencies(),
        ),
        GetPage(
          name: '/books_page',
          page: () => BooksPage(),
          binding: InformationsDependencies(),
        ),
        GetPage(
          name: '/quizes_page',
          page: () => QuizesPage(),
          binding: InformationsDependencies(),
        ),
        GetPage(
          name: '/teachers_page',
          page: () => TeachersPage(),
          binding: InformationsDependencies(),
        ),
        GetPage(
          name: '/students_page',
          page: () => StudentsPage(),
          binding: InformationsDependencies(),
        ),
        GetPage(
          name: '/absences_page',
          page: () => AbsencesPage(),
          binding: InformationsDependencies(),
        ),
        GetPage(
          name: '/teacher_account_page',
          page: () => TeacherAccountsPage(),
          binding: InformationsDependencies(),
        ),
        GetPage(
          name: '/show_student_notes_page',
          page: () => ShowStudentNotesPage(),
          binding: InformationsDependencies(),
        ),
        GetPage(
          name: '/show_student_teacher_notes_page',
          page: () => ShwoTeacherStudentNotePage(),
          binding: InformationsDependencies(),
        ),
        GetPage(
          name: '/add_lessons_page',
          page: () => AddLessons(),
          binding: LessonsDependencies(),
        ),
        GetPage(
          name: '/add_quize_page',
          page: () => AddQuize(),
          binding: LessonsDependencies(),
        ),
        GetPage(
          name: '/add_quize_question',
          page: () => AddQuizePage(),
          binding: LessonsDependencies(),
        ),
        GetPage(
          name: '/show_classes',
          page: () => ClassesPage(),
          binding: LessonsDependencies(),
        ),
        GetPage(
          name: '/show_sections',
          page: () => TeacherSectionsPage(),
          binding: LessonsDependencies(),
        ),
        GetPage(
          name: '/show_subjects',
          page: () => TeacherSubjectsPage(),
          binding: LessonsDependencies(),
        ),
        GetPage(
          name: '/show_lessons',
          page: () => TeacherLessosnsPage(),
          binding: LessonsDependencies(),
        ),
        GetPage(
          name: '/show_lessons',
          page: () => TeacherLessosnsPage(),
          binding: LessonsDependencies(),
        ),
      ],
    );
  }
}
