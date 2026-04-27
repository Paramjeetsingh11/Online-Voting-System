package com.voting.online_voting_system.controller;

import com.voting.online_voting_system.entity.Candidate;
import com.voting.online_voting_system.service.VotingService;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

@Controller
@RequestMapping("/admin")
public class AdminController {

    private final VotingService votingService;

    public AdminController(VotingService votingService) {
        this.votingService = votingService;
    }

    @GetMapping("/dashboard")
    public String adminDashboard(Model model) {
        model.addAttribute("candidates", votingService.getAllCandidates());
        model.addAttribute("newCandidate", new Candidate());
        return "admin";
    }

    @PostMapping("/addCandidate")
    public String addCandidate(@ModelAttribute Candidate candidate) {
        votingService.addCandidate(candidate);
        return "redirect:/admin/dashboard";
    }

    @GetMapping("/deleteCandidate/{id}")
    public String deleteCandidate(@PathVariable Long id) {
        votingService.deleteCandidate(id);
        return "redirect:/admin/dashboard";
    }

    @GetMapping("/results")
    public String results(Model model) {
        model.addAttribute("candidates", votingService.getAllCandidates());
        return "results";
    }
}
