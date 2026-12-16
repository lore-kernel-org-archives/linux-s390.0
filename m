Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797448017;
	b=yEuLpQYFg2kaF4O2dBLyeUi2oFKf++ufxrdmZbLM1wsH82aDRw6IsgVh5mYRwYbe+Riv
	 g7blUss8CdnrrMZkaOEiyT4VId8AtxN40PzN/oO6A0uQamkrnJ9zBffvQ/9Kt7Uq2XVlr
	 VE5r0Pb7DFFitlfRh/bywLI7nx4bwCGxBcvN9wREuXPNhr18G952Sv5/X9UUdg/PCnOtt
	 h9WqPFYfIyPHL+VEsz7Q+t2g7SJzzBeRuR/ysDk09fu/7mR9uot4tlK89f/RwYe2qx4kU
	 VYnDvk0JzTrqlaALEBOIh8ImZoz4ujr0S1pZDNYGJ0YW0lrJ9ELA/etMMI36OZ4pXew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797448017;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=Z9hdeuKFEefl8joDeAjjrFj9cmZjwcYI7xF4qFYOOSg=;
	b=G+sSgtbOOMOsyfKvURTQ4RSG4UMnTD0/R90pJvLhKmwUIldEIq4x94nTFqZwJNZCiRu5
	 xQTnD9DlAUBRm0upfhk/sTGPGtq5jwitvP6v6IXn7Yn8milg3pIYUh3gSv+UaO1g+XZ2r
	 1b7W9NEf3lhWCRfuzC3Fs7HwU796DmT/o4cm+Dk42CnWUBpxeWriLm3IS0drZXJe2fBBU
	 9f362wbja0e80zXEd7leamEETfrDZFMBuQX/afBUM3tyAv713qdDhh2OT5b4BKYqR7XjF
	 +R3GQk3GK6biSHH4ErkQwyxRkkSVoaV0MxMaL6Zu4sqMx2xVCl9yFogF7ilG4b7E5oQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=k5OUWXKF;
	arc=none smtp.remote-ip=209.85.160.45
Received: from mail-oa1-f45.google.com (mail-oa1-f45.google.com [209.85.160.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDBA7606A320
	for <linux-s390@vger.kernel.org>; Wed, 16 Dec 2026 19:06:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDBA7606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=k5OUWXKF
Received: by mail-oa1-f45.google.com with SMTP id 586e51a60fabf-483c607ccb4so1293346fac.0
        for <linux-s390@vger.kernel.org>; Wed, 16 Dec 2026 11:06:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797448016; x=1798052816; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Z9hdeuKFEefl8joDeAjjrFj9cmZjwcYI7xF4qFYOOSg=;
        b=k5OUWXKFiH0a5p6gJL0cloaLTSHJY+tmOWDoFa3kQeM+T7bULrpjTAR9pBt7Zd2t4t
         9YMhjULV3DE5AaEBVSoTZaznYfVh0o5Bt9zH8tAYmXjU9/35VNKfbXpVlGhxPVjmrQP1
         mn+3ySg8wEyOCv0sRE8ELwDdeakVF1ufhE7lEypSDna/MFfHbTDDI3ZgqoIwGlZvuUyb
         biK83J75Ci04MUSPawR/W4PAO0haBcvaZrQz2e19swrCEDvvWHmw7/28+yyRDo9GqlLy
         EacuNUdRVvvjcfSFwWSIxVF+YkKWdvV3WzGAKRprPbOX/6ZTYXuc+eVDvtt+lBVXAlWI
         6MlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797448016; x=1798052816;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Z9hdeuKFEefl8joDeAjjrFj9cmZjwcYI7xF4qFYOOSg=;
        b=FTktDCzHEu0+WkLK/qDyBzVZyYp5J2mxTT1KhnG11B6bpdthMOng4Wx3z1kpT6vXEG
         f6nl4QqbybFCFnYrpOSvDsNsiXp5cR1yRuKZ54V7eyBvJDz9CyXwLZMBdGnlsW82tGE2
         ZpGXUUZB99QLvAeWyfIUZVAlWVPVb+8+Yn+nOk4lIXydwofV2SmDDx9zHPHSR+wTaa7W
         MSsX8xiNX7vxvDM8kTZ5FS0iRdvnD3pvqbFYIKp9vrfsAoAFHL44wtccbGHmkJl9zPe/
         tlk7TzFeiI3XsauEH8h5PaUdCOToASHq/z5OjHAsbPh9XUBCaQ4eHxbinaOB2gW8F1Nj
         sygQ==
X-Forwarded-Encrypted: i=1; AL+hErGbExxp0o9USGkJbOZMgoJ0X01ayBm0U9xh7uipaOiS1Dk5lxpKHe6lpgR+23WV9vLsAyRryppV5pNJ@vger.kernel.org
X-Gm-Message-State: AB4q+uGoAAE5NJ9t7yl4qPhB+IVccp+WWQqnVKgStmn9jJ8CXvPpka+q
	gDg5lqfRPD2Nc3uu3BHWfX5d/qwurRTg3GGGY9ANObQYSkgRm+3Rq3C7SWdsU73om8M=
X-Gm-Gg: AZFdTZcc6q0KTpHw9C4l3VUJ+DPj9Yvn3wTXTs/b0Hy5eJe1cTh7UKkqGvaQQUp0ECE
	GZNCXPvEXSz7SApE3dsIU0ebR5CDeX/E6yJbRYRr9trSQveoRxqRlFfp+hd+peTv12w1RVGM5mw
	IvLIXoNQ7vD5NZVPKxV+a5T3V1Tex4m8bif0sfqy85SfZQH6lqkOmGCYMPqLBebIgEVkg6JbWyx
	qPA2CBdPw4dQWa4tYbb7/N/mGxgAhbN2sBsEY70GBQBLInzoqR2djvqi9XCH/2dN+swJYRS/cEJ
	5DF0GDqJNUcfZMFQhcH24ITx2WZuTrffOPtMupNX5cwdfKDIUAojCYb3MqT5VyL0Ql6i7nXAYBy
	nhvi941CSZcLMqByEKqiH3VSlXBfwK1WGN2zqWXcNgXag7pJa5V2QT9J6trg8WlAJ+wwJ/8H6uB
	P37NtemaAZNeZ+OqxpN4keoVOYPn7btH/EvPFthRzmNVw+SjBzogVkh6j9mYHuFwE5/mVJZw4d7
	Jj7ZHp+Mlw9B80iOvvBhJyt7Lo9eUbfhJQV/JGDp7dcSTXI1G9sMD0iNocHcKD0guVMWxpkutXy
	zrIt20dv5Z8dGnCdMw9gtbiTheeLIKvojoDsQi7Hv2x04XXCIhmYZoQzmpMdYTypla115DyXimd
	6KyOHIaPpNRs/ShEXInrcU62E05CnoF9CjZWHbwXTjVtrOQeEnq+xkxDolN5Znxa2YD/j
X-Received: by 2002:a05:6871:81d6:10b0:50a:afc9:f23c with SMTP id 586e51a60fabf-50aafc9f5e9mr1251463fac.58.1797448015839;
        Wed, 16 Dec 2026 11:06:55 -0800 (PST)
Received: from [192.168.0.102] ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-506bca08b7asm5686884fac.15.2026.12.16.11.06.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 11:06:54 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Stefan Haberland <sth@linux.ibm.com>
Cc: linux-block@vger.kernel.org, Jan Hoeppner <hoeppner@linux.ibm.com>, 
 linux-s390@vger.kernel.org, Heiko Carstens <hca@linux.ibm.com>, 
 Vasily Gorbik <gor@linux.ibm.com>, Ellen McIntyre <ellen@linux.ibm.com>, 
 Volkan Unal --suppress-cc=all <vunal@linux.ibm.com>, 
 Christian Borntraeger <borntraeger@linux.ibm.com>
In-Reply-To: <20261216163444.1812752-1-sth@linux.ibm.com>
References: <20261216163444.1812752-1-sth@linux.ibm.com>
Subject: Re: [PATCH 0/7] s390/dasd: FBA cleanup
Message-Id: <179744801310.363084.10561632993948980935.b4-ty@b4>
Date: Wed, 16 Dec 2026 12:06:53 -0700
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2

On Wed, 16 Dec 2026 17:34:37 +0100, Stefan Haberland wrote:
> please apply the patch series for the upcoming merge window.
> It applies onto your for-next branch.
> 
> The series contains some small improvements and cleanup for the DASD FBA
> driver.
> 
> Ellen McIntyre (1):
>   s390/dasd: fix coding style issues in dasd_fba.c
> 
> [...]

Applied to for-7.5/block, thanks!

[1/7] s390/dasd: fix coding style issues in dasd_fba.c
      commit: 61458ac5e9134dbaae8c4f14c0298a7730577acf
[2/7] s390/dasd: Add device type defines for FBA devices
      commit: 1af8d9c1279da76c17369185f8ff122ea71f4296
[3/7] s390/dasd: Restrict discard support to virtual DASD devices
      commit: dbb125befe4a3980bff568ee77a1e2e97c793976
[4/7] s390/dasd: Make FBA discard support conditional per device
      commit: 21d704ed434715a08a75b3a26f148af62439b828
[5/7] s390/dasd: Fix memory leak in FBA driver initialization
      commit: 6c7ecea37194989f1bf47cd5a1551af5f659b2db
[6/7] s390/dasd: Fix dasd_vol_info_req leak on module unload
      commit: 12cd6854edbe4dcc3dabb6e0d4a91b944ed94b9c
[7/7] s390/dasd: Fix off-by-one in FBA dump_sense CCW print loop
      commit: 8fec43350b6834372b0246193694b59fa815781b

Best regards,
-- 
Jens Axboe



