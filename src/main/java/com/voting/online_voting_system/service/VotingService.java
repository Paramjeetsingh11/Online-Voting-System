package com.voting.online_voting_system.service;

import com.voting.online_voting_system.entity.Candidate;
import com.voting.online_voting_system.entity.User;
import com.voting.online_voting_system.repository.CandidateRepository;
import com.voting.online_voting_system.repository.UserRepository;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Service
public class VotingService {

    private final UserRepository userRepository;
    private final CandidateRepository candidateRepository;
    private final PasswordEncoder passwordEncoder;

    public VotingService(UserRepository userRepository, CandidateRepository candidateRepository, PasswordEncoder passwordEncoder) {
        this.userRepository = userRepository;
        this.candidateRepository = candidateRepository;
        this.passwordEncoder = passwordEncoder;
    }

    public void registerUser(User user) {
        user.setPassword(passwordEncoder.encode(user.getPassword()));
        if (user.getRole() == null) {
            user.setRole(User.Role.VOTER);
        }
        userRepository.save(user);
    }

    public User getUserByUsername(String username) {
        return userRepository.findByUsername(username).orElse(null);
    }

    public List<Candidate> getAllCandidates() {
        return candidateRepository.findAll();
    }

    @Transactional
    public boolean castVote(String username, Long candidateId) {
        User user = userRepository.findByUsername(username).orElse(null);
        if (user == null || user.isHasVoted()) {
            return false;
        }

        Candidate candidate = candidateRepository.findById(candidateId).orElse(null);
        if (candidate == null) {
            return false;
        }

        candidate.setVoteCount(candidate.getVoteCount() + 1);
        user.setHasVoted(true);

        candidateRepository.save(candidate);
        userRepository.save(user);
        return true;
    }

    public void addCandidate(Candidate candidate) {
        candidateRepository.save(candidate);
    }

    public void deleteCandidate(Long id) {
        candidateRepository.deleteById(id);
    }
}
