Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797668365;
	b=UuR91Kk+gBQPp/O0zEK//N1OTJZWIjHKaFPjQH5+VO+JxgLljuqBfycVDHSXl/o3yO2y
	 Ba98ZOdjQTuSxPy0IHv7BpLqDdPcDzxKnj3OBx6SZumPMRwmf8pDmlTc60T5pkxfjOx/h
	 en7BSzHMcNSIxA5tH6l3y6bb069VQlElsvcZ8NOwTA4t3FRbUcm6aGRJqNu/BX9wkNj/c
	 Mab9ZQUE1zCwJWEI3/UiieUHoZeYFzNv0D8xzLj323p5RWWdqF7xvGMkhY+kUHstmXWz0
	 jM4Q8m8NRZtUDNcOZCqmMGQ+Dw3mbVBxRfwVQZ4v4wXP26dJ9l1WQpismLf0PybNaQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797668365;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	b=DhV9sw0UuYWtpWjzhvIN2iNpEKNolcDKFu6U1cUB3XhMZvfnzky5oOmkSufIHltBn5ZO
	 zDbIVN83lJsGj2vdXDHsgl0ymr6Y3odoylpTAdK1/jAGXntVC9VaeZ4vjZ7OVu++fNF0i
	 NIrEmxrj7pcg+D6+2h8fwtm/HUMZFgjQsdbfG9rEPtB5WVB3B+WNIQhS8cvZIvjJN0zwD
	 hBLnNTNdD8cf/2LXBCb7ZV7rn+cWdB9MygU77EW/E5UFHlNv8yd6h/wSbpO5WpJMs4exA
	 QnJnimKg9RwzlcUu4BRkN2TL0s/dRNsRe/qN5paxmCC98rMHb4ynnGWAC3k/BxlwaBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OzFdxjZc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A264F606A32F;
	Sat, 19 Dec 2026 08:19:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OzFdxjZc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 888D61F000D9;
	Sat, 19 Dec 2026 08:19:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797668365;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OzFdxjZcf3pCO69AmWV1PEkx+ETrelkyUs+mYi8pNI95C/4DqyI+BszRAQtQg41/4
	 WPQPtn83PmHLSTT7e9WLM3DTbNTmIhw28MCgCPEqF9J8Oz4xfxL9wlDL618UKQ0sgn
	 jl0iLbEVOFNMqR78v31hQLLQFyf9ObjjusKI+RQTYDLeLesP8QweP/gpZU52tBAXsJ
	 zz1DehunXnu06ut/ZYDL8VUgnyHv/D/sUuJtKxO+oJWThoSCmlt/PxLUWstZjAN7sq
	 iyzIuAS213B0JRCt641oKAPo+Vgo+t84HGXZE2oW14Ln/TaM8qN6ToGQXvN/BFgP7K
	 LBbWc1ZiDd/1Q==
From: netdev-bot+sinfo@kernel.org
To: Bryam Vargas <hexlabsecurity@proton.me>
Cc: Jakub Kicinski <kuba@kernel.org>, Alexandra Winter <wintera@linux.ibm.com>,
 Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Willem de Bruijn <willemb@google.com>,
 "David S. Miller" <davem@davemloft.net>,
 Hidayath Khan <hidayath@linux.ibm.com>, netdev@vger.kernel.org,
 Nagamani PV <nagamani@linux.ibm.com>, linux-s390@vger.kernel.org,
 Simon Horman <horms@kernel.org>, Thorsten Winkler <twinkler@linux.ibm.com>,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v2] net/iucv: reconcile the socket state when
 connect() severs the path
Date: Sat, 19 Dec 2026 08:19:24 +0000
Message-ID: <179766836409.382735.2635288103751176367@kernel.org>
In-Reply-To: <20261219-b4-disp-2c508754-v2-1-7895d7e943a4@proton.me>
References: <20261219-b4-disp-2c508754-v2-1-7895d7e943a4@proton.me>
Auto-Submitted: auto-generated
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi!

This is an automated message. This series looks like a fix, but its
commit messages seem to be missing some information:

 - How the issue was discovered, e.g. hit in production, hit during
   development, syzbot report, manual code inspection, LLM or static
   analysis tool scan.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
