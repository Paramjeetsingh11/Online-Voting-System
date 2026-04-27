package com.voting.online_voting_system.controller;

import com.voting.online_voting_system.entity.User;
import com.voting.online_voting_system.service.VotingService;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;

@Controller
public class AuthController {

    private final VotingService votingService;

    public AuthController(VotingService votingService) {
        this.votingService = votingService;
    }

    @GetMapping("/login")
    public String login() {
        return "login";
    }

    @GetMapping("/register")
    public String register(Model model) {
        model.addAttribute("user", new User());
        return "register";
    }

    @PostMapping("/register")
    public String registerUser(@ModelAttribute User user) {
        votingService.registerUser(user);
        return "redirect:/login";
    }
}
