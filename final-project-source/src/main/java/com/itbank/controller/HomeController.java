package com.itbank.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.servlet.ModelAndView;

import com.itbank.model.LCKVideoDTO;
import com.itbank.service.LCKVideoService;

@Controller
public class HomeController {
	
	@Autowired LCKVideoService videoservice;

	@Value("${home.youtube.videoId:vXZE4gJ2yI4}")
	private String youtubeVideoId;

	
	@GetMapping("/")
	public ModelAndView getLCKVideo2() {
		ModelAndView mav = new ModelAndView("home");
		List<LCKVideoDTO> videos = videoservice.getVideos();
		mav.addObject("videos",videos);
		mav.addObject("youtubeVideoId", youtubeVideoId);
		return mav;
	}
}
