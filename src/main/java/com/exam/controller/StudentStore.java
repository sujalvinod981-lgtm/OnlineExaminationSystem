
package com.exam.util;

import java.util.concurrent.ConcurrentHashMap;
import java.util.Map;

public class StudentStore {

    private static final Map<String, Student> students =
            new ConcurrentHashMap<>();

    public static boolean register(String name, String email,
                                   String password) {

        String key = email.trim().toLowerCase();

        Student student = new Student(name, password);

        return students.putIfAbsent(key, student) == null;
    }

    public static boolean login(String email, String password) {

        if (email == null || password == null) {
            return false;
        }

        Student student = students.get(email.trim().toLowerCase());

        return student != null &&
               student.password.equals(password);
    }

    public static class Student {

        public String name;
        public String password;

        public Student(String name, String password) {
            this.name = name;
            this.password = password;
        }
    }
}
