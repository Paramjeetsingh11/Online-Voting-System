package com.voting.online_voting_system.controller;

import com.voting.online_voting_system.entity.User;
import com.voting.online_voting_system.service.VotingService;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.security.core.userdetails.UserDetails;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

@Controller
public class VotingController {

    private final VotingService votingService;

    public VotingController(VotingService votingService) {
        this.votingService = votingService;
    }

    @GetMapping("/dashboard")
    public String dashboard(Model model, @AuthenticationPrincipal UserDetails userDetails) {
        User user = votingService.getUserByUsername(userDetails.getUsername());
        model.addAttribute("user", user);
        model.addAttribute("candidates", votingService.getAllCandidates());
        return "dashboard";
    }

    @PostMapping("/vote")
    public String vote(@RequestParam Long candidateId, @AuthenticationPrincipal UserDetails userDetails) {
        votingService.castVote(userDetails.getUsername(), candidateId);
        return "redirect:/dashboard?success";
    }
    
    @GetMapping("/")
    public String home() {
        return "redirect:/dashboard";
    }
}
