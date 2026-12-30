package com.example.demo.controller;

import com.example.demo.dto.MemberForm;
import com.example.demo.service.MemberService;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;

@Controller
@RequiredArgsConstructor
public class HomeController {
    @GetMapping("/signup")
    public String getMemberAdd(@ModelAttribute("member")MemberForm memberForm) {
        return "signup";
    }
    private final MemberService memberService;

    @GetMapping
    public String getHome() {
        return "forward:/article/list";
    }

    @GetMapping("/login")
    public String getLogin() {
        return "login";
    }

    @GetMapping("/logout")
    public String getLogout() {
        return "logout";
    }
}
