Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798128566;
	b=qR+5PhBqbcpak9j08F86E62XlSq4TqOnW39FGJsl7qkzoNPh9Od3VlFbb64s5fsgqo7J
	 gD5p4DUP2x1k1trJXQ8azt2SnUG4M/wvyyZ/cfrVaHCqFyYR213pWXuFVKtKmoyP0e1YU
	 nmw1iodsLPaofSz6RoBM1pda+FX3KU8BICr8GOEBARO0CR8uOXmBUpLbj4y8FixJ0+gay
	 sSvFZSOB3FxmYlq8iqi6f4+AXYRWDQx8OnT6U2Nhvhzim7qs2x9sMWWgHT3T5yQpSuald
	 U/HuptOLGe6hGeSUHkNem/6ejHHnBDXRfC4MfBQCHflaQfWQS7IDNgEKy9/9MAVsqVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798128566;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=fQrUX/9EAS9TiTjPGrPmXLsWvpqnndIsg0LYFfTT9Y0=;
	b=cboHQ+GlW+SVicN8Ni5BfXu2mfefxOiMnv7YdClJTf3EFcF8juLYBoGTORHGI9+8ktI5
	 +u2YkGYEnSqDE4zPgl9x0ePv6tgu30OGm5wB0EmVftm+AJElDqu5rwF/llFj1OOncmCdu
	 PRUxUaHtUtDU1HgZrFJRfiuqzcUWyD5gKqmlYjKP8rNMWiautypAUb49TevyfRXcqJbQ3
	 uxzwthwx502IIt4JcfutV76pJHbSGoU5R7XnBuoFQqJltrOt8EacXuYvS7H6p41ltTaXV
	 E+Lh7nWED0jca11WmWEcZzVGr7H6KZ/fYlWqkMz+H4tK2jgzPLYOKPdlHDyaP+qkLGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rKZqqu4K;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78539606A31F
	for <linux-s390@vger.kernel.org>; Thu, 24 Dec 2026 16:09:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78539606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rKZqqu4K
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-387486ad5abso5303313eec.0
        for <linux-s390@vger.kernel.org>; Thu, 24 Dec 2026 08:09:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798128565; x=1798733365; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fQrUX/9EAS9TiTjPGrPmXLsWvpqnndIsg0LYFfTT9Y0=;
        b=rKZqqu4KKU+ZjBI+PXWJ0Q67Soo0gGR648Sb2MWOBMYx1qChesv7elSyLaJY8roiNi
         4dlvvRWIKSESa8JvEwl+51zNCQFeIsQjGojz3y1O6xW4AlDj8jvEM/xVlt/U8mrlGLMB
         xA2GBzKyCb2Lr35lUJoVINODpF2GzmrCxR91lYN4h8JzxLNqTxqit7ZqsK9Mtr/LVRaP
         qGlQ3j7nDRlUBHB1izhGknOzGZmlo4NJ4wAag7EsAYwpQs54HwCxBFXfRzoJltUveGgM
         Jfmu08rz6eKKm8+LXt8iuAUHa/q5iRFULgob4QZqWi69Kf3fvC7Jus5GbCBCqHFV/1EM
         Do5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798128565; x=1798733365;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fQrUX/9EAS9TiTjPGrPmXLsWvpqnndIsg0LYFfTT9Y0=;
        b=jSC1rytWDeQwzJj6Vs6pOeK6iA3V+0GVfsK8EKxieYQXQqrYEWwq+E/oKpIp2j1gM1
         AOWY2BvlxiMnAIbmTeGMBZuLhS3pJj2rUthr00JmHVRl5eoEBr8OMClZcvXNvXqWhNCN
         HGZddylNvE72exl3hWL7ZJNPFN8/tQX4BWT5KNOsC+o6JjmOZTNJ6/cwCX/Um3EvuZOm
         fbzHoGVsjBcs48ivMBXkY8BjIzjNl3k178n6xyBiYj7qYNm2MF6iomBuEHxoC/T7j24q
         0ktqHSDUBThgCtUfzt+UIPxCZcSqvsENpDihYT2lUjJM66TZ5FG2JsseDblQDRnN33m2
         HlIQ==
X-Forwarded-Encrypted: i=1; AL+hErEgRlmKK9nKP3waRmxrH84PiLqw4nsnqbC0TqmgDO6fPQRqZ2MII1m7Er2gvsDy62exx5mUhmCumskV@vger.kernel.org
X-Gm-Message-State: AB4q+uGIb8ixbs7PgEvRed85Lf/tvhio7CFMgd8JvDSh9rdsmgCFJ+1V
	gtkMRVd2VtKEChCfyFdaAbwOnAcLMaLw9/vZ9Df6IvmUtuYX2LRB52v/
X-Gm-Gg: AZFdTZcFCoKJH3fLIfj+Og80eJ332KRaPUdAIad9uKcDdUUphmBvs82cCQ7bcO4KJf+
	U1P6rdvdtrWYEHMT3uMyv2dqaxurv8lZIf+GL5eEPz6JK0uJJLyV6XsuB9fdIxAlOQzNNVWP0oT
	vKSUF9+MmdehJlfgMGBNwswzC5CV6xPcS6wNgf4r21LPUEFo3ZtxXgbCk4ZAVvH+zgkHvz8yKUr
	mPIBMbffjv3AcMpje4Jr7Yu0ElsDyxTD76YVgev4YESCiQpizjHE4HYqfCPvKIPoSrCePItvn1e
	bE/nEwoKxGINJQsSlQySYNJqFp2+7gF02g6xRUeSHqJG1gJtoZ2021G61LifrBFV4tRZkZkJNjP
	ZoQDI/U26lwyGLILx4vl2NhNcAC5pBOeSwo2xzrJC/RtQNABkQLDuc0L0Fe++T6qCiqLdRanZ77
	bPntzs0Sltm+TVCMqvfIFWHEupIa4CeJ0Zx+AYsvDJt9//HzSyirWjEmMig4gcR/LB2LEwqgNWd
	Ck8apOz9YQr/troJ/F19T71cn3ZoDbY1ZD9rZNz4LkInxFXIkJs3VKJ8yVotTHO8YmK6FLGWmlr
	d3J8tYZoDnxMsn4teBXtLjz0dQCQ+NqCwa5DCJt9ijMEPOgBDp+R1CaHKrQdyv7Sm7O7FvYdwbb
	klI4OMzd0ku7iRL+sMiSfr7gmeRIHKefWFeM2Q5Y+K3K31UjaDgms01c+EvLfZxHFhP7bqDf1kw
	==
X-Received: by 2002:a05:7300:6c84:b0:38d:5c0:9b0c with SMTP id 5a478bee46e88-38d05c09ba3mr10324239eec.16.1798128565359;
        Thu, 24 Dec 2026 08:09:25 -0800 (PST)
Received: from 1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.ip6.arpa ([128.14.31.132])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d032063cdsm20159110eec.29.2026.12.24.08.09.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 08:09:25 -0800 (PST)
From: Ruofan Zhu <zhuzhuzhuzai@gmail.com>
To: Andrew Lunn <andrew@lunn.ch>
Cc: "D. Wythe" <alibuda@linux.alibaba.com>,
 Dust Li <dust.li@linux.alibaba.com>, Sidraya Jayagond <sidraya@linux.ibm.com>,
 Mahanta Jambigi <mjambigi@linux.ibm.com>, Tony Lu <tonylu@linux.alibaba.com>,
 Wen Gu <guwen@linux.alibaba.com>, netdev@vger.kernel.org,
 linux-rdma@vger.kernel.org, linux-s390@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH] net/smc: update link references in smc_cdc_msg_validate()
Date: Fri, 25 Dec 2026 00:09:21 +0800
Message-ID: <179812856196.1911.14692375808151689857@gmail.com>
In-Reply-To: <40aba824-b56a-44a8-a7ae-fe230e3853b3@lunn.ch>
References: <20261223170145.74857-1-zhuruofan.zrf@alibaba-inc.com>
 <179804542085.3287.8006338285816503365@kernel.org>
 <179804598243.14107.13184745656134319779@mail.gmail.com>
 <40aba824-b56a-44a8-a7ae-fe230e3853b3@lunn.ch>
Content-Type: text/plain; charset="us-ascii"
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

Hi Andrew,

Fair point -- it is unlikely to be triggered in normal everyday usage.
In our test we injected the failover_validation CDC artificially to
reproduce it deterministically, so outside of a narrow multi-link
failover race or a misbehaving peer it shouldn't happen easily.

Best regards,
Ruofan
