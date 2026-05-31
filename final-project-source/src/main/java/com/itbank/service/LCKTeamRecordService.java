package com.itbank.service;

import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Service;
import org.springframework.web.client.RestTemplate;

import com.itbank.model.TeamRankingDTO;
import com.itbank.model.TeamRankingsResponse;

import java.util.Collections;
import java.util.List;

@Service
public class LCKTeamRecordService {

	@Value("${lck.ranking.season:lck_2026}")
	private String season;

	public List<TeamRankingDTO> getTeamRankings() {
		try {
			String url = "https://esports-api.game.naver.com/service/v1/ranking/" + season + "/team";

			RestTemplate restTemplate = new RestTemplate();
			TeamRankingsResponse response = restTemplate.getForObject(url, TeamRankingsResponse.class);

			return response != null ? response.getContent() : Collections.emptyList();
		} catch (Exception e) {
			// 네이버 API 실패/시즌 id 변경 시 빈 목록으로 graceful 처리 (페이지 500 방지)
			return Collections.emptyList();
		}
	}

}
