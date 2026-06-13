<?php
require_once __DIR__ . '/../helpers/response.php';

class AcademicController {
    // These match exactly what the frontend StudentManagement.jsx and ExamManagement.jsx use
    private array $schools = [
        'SOICT'  => 'School of Information & Communication Technology',
        'SOM'    => 'School of Management',
        'SOE'    => 'School of Engineering',
        'SOLGJ'  => 'School of Law, Justice & Governance',
        'SOHSS'  => 'School of Humanities & Social Sciences',
        'SOVSAS' => 'School of Visual & Applied Sciences',
    ];

    private array $departmentsBySchool = [
        'SOICT'  => ['Computer Science', 'Information Technology', 'Electronics'],
        'SOM'    => ['Management', 'Business Administration'],
        'SOE'    => ['Mechanical Engineering', 'Civil Engineering', 'Chemical Engineering'],
        'SOLGJ'  => ['Law'],
        'SOHSS'  => ['Humanities', 'Social Sciences', 'Psychology'],
        'SOVSAS' => ['Visual Arts', 'Performing Arts'],
    ];

    private array $branchesByDepartment = [
        'Computer Science'       => ['CSE', 'AI', 'DS', 'CYB', 'ML', 'ICS'],
        'Information Technology' => ['BCA', 'BIT'],
        'Electronics'            => ['ECE', 'EC-AIML'],
        'Management'             => ['MBA'],
        'Business Administration'=> ['BBA'],
        'Mechanical Engineering' => ['ME'],
        'Civil Engineering'      => ['CE'],
        'Chemical Engineering'   => ['CHE'],
        'Law'                    => ['LLB', 'BA-LLB'],
        'Humanities'             => ['BA'],
        'Social Sciences'        => ['BSc'],
        'Psychology'             => ['BSc-Psy'],
        'Visual Arts'            => ['BFA'],
        'Performing Arts'        => ['BPA'],
    ];

    public function schools(array $params): void {
        $result = [];
        foreach ($this->schools as $code => $name) {
            $result[] = ['code' => $code, 'name' => $name];
        }
        jsonResponse($result);
    }

    public function departments(array $params): void {
        $q      = getQuery();
        $school = $q['school'] ?? null;

        if ($school) {
            jsonResponse($this->departmentsBySchool[$school] ?? []);
            return;
        }

        jsonResponse($this->departmentsBySchool);
    }

    public function branches(array $params): void {
        $q    = getQuery();
        $dept = $q['department'] ?? null;

        if ($dept) {
            jsonResponse($this->branchesByDepartment[$dept] ?? []);
            return;
        }

        jsonResponse($this->branchesByDepartment);
    }

    public function fullStructure(array $params): void {
        $structure = [];
        foreach ($this->schools as $schoolCode => $schoolName) {
            $school = ['code' => $schoolCode, 'name' => $schoolName, 'departments' => []];
            foreach ($this->departmentsBySchool[$schoolCode] ?? [] as $dept) {
                $school['departments'][] = [
                    'name'     => $dept,
                    'branches' => $this->branchesByDepartment[$dept] ?? [],
                ];
            }
            $structure[] = $school;
        }
        jsonResponse($structure);
    }
}
