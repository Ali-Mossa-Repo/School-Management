class APIs {
  // server url
 // static const server = 'http://192.168.43.65:8000';
  static const server = 'http://10.0.2.2:8000';


  //APIs url

  //
  static const send_email = 'https://api.emailjs.com/api/v1.0/email/send';

  //login
  static const login = '/api/auth/login';

  //logout
  static const logout = '/api/auth/logout';

  //news
  static const news = '/api/events';

  //teachers list
  static const teachers_list = '/api/GetTeacher';

  //results list
  static const results_list = '/api/GetQuizze';

  //resutls details list
  static const results_details_list = '/api/GetResult';

  //get attendance
  static const attendance = '/api/GetAttendance';

  //get time table
  static const time_table = '/api/GetTimeStudent';

  //get students list
  static const students_list = '/api/Get_Students';

  //get teacher classes
  static const teacher_classes = '/api/get_classes';

  //get teacher sections
  static const teacher_sections = '/api/get_sections';

  //get teacher subjects
  static const teacher_subjects = '/api/get_subject';

  //get teacher schedule
  static const teacher_schedule = '/api/Get_Schedule';

  //get teacher lessons
  static const teacher_lessons = '/api/get_lesson';

  //upload teacher lessons
  static const teacher_up_lessons = '/api/create_lesson';

  //get curriculum
  static const get_curriculum = '/api/GetCurriculum';

  //get books
  static const get_books = '/api/GetBook';

  //get question
  static const get_question = '/api/GetQuestionLibrary';

  //get subject by category
  static const get_subject_by_category = '/api/GetSubjectByCategory';

  //get lessons by id subject
  static const get_lesons_by_id_subject = '/api/GetLessonForStudent';

  //get courses
  static const get_courses = '/api/GetOnline';

  //get teacher accounts
  static const get_teacher_account = '/api/show_accountant_teacher';

  //show student notes
  static const get_student_notes = '/api/show_note_student';

  //set note
  static const set_note = '/api/create_note';

  //get studetn notes
  static const get_teacher_student_note = '/api/show_note';

  //delete lesson
  static const delete_lesson = '/api/delete_lesson';

  //delete note
  static const delete_note = '/api/delete_note';
}
