Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796131996;
	b=ZBGG2ExazyJrLCZLuR+9WPhnk7nWoPPHDpXHBOzLBDPqOCWmJSCM7z7/sxlxEBeCed+K
	 sKMZBZgytAXXQWFiL+/gNb1uA0TilSh88TtTMj9HY1EbqnDkPy1QyotcNY7IxdVoYS0Ws
	 UAsizZrFHbMHGNH+PC7ikMkO+ixwFA++KSrzTFHPEOZeWHbj9FJQHmuR22TjAWhOc7xmq
	 ppoEmzkBfurpsUHl/bDWs0i/LxYb5AgbtOBWf55qFT9o7IbbcoOCHLJ67mtUIA6bnZND7
	 loIeXISUSlb20e91CA4v9JLAgPTzn59Z9FDQRsUwI+sn9ilmAiMOLsJc/poSbM7fo3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796131996;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ikN0upR5tnFQFRdpe+5QUov3FIJ73+SRb6KXQnjiMic=;
	b=3p+AV6sFnGK0iaXERuCVi66TGaOSvpQhLvSu78neIjtsTkwlRIGkbEefJ8bJK6X7rwPF
	 qws7MpPOCCWLD65LVzv/JUbNbibcmFeRhtHIp5Qi9t2LIeI9EdTN4zJ/m8tpmjYCG4Rus
	 AInxXG+7+42fyX2OAsCw9VUCukrIigeA+5f9GiOnGOB37GO928Op1skiRRIWEz/NqKdLu
	 E6MBx6YecZKvfuRpGVBSUMkRvWq8PULF8xN7Qr3JLK1N5kEa63r8H8gfpUx6RIluRF5ll
	 wqXVGHlpmma6kS2G678Rz3+0C2vbhBcvSloFjOsq2/XbtJb7/6L1OTPeKDoDksWl5ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=DSUvV7+V;
	arc=none smtp.remote-ip=209.85.219.42
Received: from mail-qv1-f42.google.com (mail-qv1-f42.google.com [209.85.219.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 761C4606A327
	for <linux-s390@vger.kernel.org>; Tue,  1 Dec 2026 13:33:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 761C4606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=DSUvV7+V
Received: by mail-qv1-f42.google.com with SMTP id 6a1803df08f44-9211bbce3abso90322256d6.3
        for <linux-s390@vger.kernel.org>; Tue, 01 Dec 2026 05:33:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1796131995; x=1796736795; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ikN0upR5tnFQFRdpe+5QUov3FIJ73+SRb6KXQnjiMic=;
        b=DSUvV7+VuyuT45QOwhZPTmKN7YMqYzMsqq0aD/RID4AnYNJWgbXOxsXI2FKRP3RAnD
         wWpFtrdxZdSQmBEZIvR+wwYcYpuiezetCXikj/zcU1kCT1tqlGfIfFryVgZrEGHFDfBU
         HzstpzGcqEYNUoXr8V5HELv9C60iA2ZBkLExBOtiPmEQubQzLF9+5LXNe0GwBbjB5bJ0
         U1bIbx6zba18gLYDwSdrd6oJszObfz8LlkpbYJWZFSrMMZQppipvnxHjgYagGUhv9du9
         bwUxAXle2OphlGKlwDWRpE+99WudWyPWwHqbuXrBKmnMCr9lTofU9KcX9WrRN0ssh9zQ
         M6tQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796131995; x=1796736795;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ikN0upR5tnFQFRdpe+5QUov3FIJ73+SRb6KXQnjiMic=;
        b=PX9iV4vQ5PQSp5V/2zoS70M+Xcax4r9MLoeNuvULtsC9BZHIGd2kX1DVrKGp7uK1Ad
         CgxQ1SdjzWQlgtIFfeILa1fLdcQgTLSotykpFSbdqiYs+mDLnpaIyzePlLJYADLOBdWx
         zqC96lvrHkvNuROvCXOTToeer3mzZ72r2Clo1jJMkuiuPxM22FwHHwcVd1UfFEN3mGhB
         8kR7u46+Da7HY9UeXEZsVE5lnwvqxoWyg2vNmfe1piHUCD05oJDHh7msUjqz0WVcdH/Y
         h9+5yC5acgILMm+YjrYJibS+Iq8ttFerMehVWNlSj/Vx/UZytAhqdSJDFAgedn3rNeRH
         68lA==
X-Forwarded-Encrypted: i=1; AL+hErHdbfkjpRS3YRFX92t7RMZGzHcr0R63FHm1XOiE4OaxMHUBh64qoFrnHNMtjTq2710htiZ6NpPXoxVM@vger.kernel.org
X-Gm-Message-State: APuU4Z8brtlOltANSZXK6SSOAWHH3d/a+Lhy7F7YfZavFYYz9toa7d5a
	ZZkLf7snoJtHDnwwbMuXn6LiafouwruD+yC08j/Cnk1fPQbZrt+O0qebX5iyoTIiIE0=
X-Gm-Gg: AZFdTZcomPHAVS3cjGDC2GZ6FOsYxbOqWQ0M9RQdO575qHO2EGPldHnxDW1enbjmNB0
	4YmfIZYZqeaMIXVz+eIscXXmXLZcdCbYTouav+mL9hNw8YlHcny1Q9v4jzWxHuSfAMICa9OLa+k
	/bINeXTxYopzl273G2BvMPspBb+FFz2oJw5Li69mI5ghuYvR4QbmpT441v7pzg+DrFM5lLKphXv
	7QDek4rnKrQfjJV+rAIm5YutXJ0+g0aMFbHRqvw+oDfLKDsbCidCbWjer7iI46AgB35w1+evi7x
	fYybbabvX0CYIYeo8Uq09RKVzEVM8/NTfMh+kkEVyHQLuMOOawL/6+7wT+/Yaz1vtGxlTq8Qmli
	Z4GOZfxcqvk2kpDt4ZRxWUY7sQtDIcpDDVJb22Fy/DhCxatUbVinErg6CWGVi5rb0tpA2TtAGrW
	DZPht62qHOPJY12Lm3WFvKaNNJI5CFj39tV5SxA8KSJIqOy/xaaUFo1zTCvCxwq1P6QXniC0Cgr
	E7wtLclv323lDaSkAz/Ss3GGpbH5HzM1cSfm6uRiO9vqqn82K3FVZWk1242DluPyf0OSb+usPhg
	yMCm2lPQtJHGOgPIzrWj7XBQd4yT1XlPEiUnAbQ7DU7EyA8wIClf9f/A0elzxYWpar1BUulOu19
	CuA==
X-Received: by 2002:a05:6214:1d06:b0:920:faca:a7f with SMTP id 6a1803df08f44-92134b393a1mr711905506d6.48.1796131995409;
        Tue, 01 Dec 2026 05:33:15 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:f93e:7018:6806:9e16])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134a15b99sm323278196d6.38.2026.12.01.05.33.14
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 01 Dec 2026 05:33:15 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: Mahanta Jambigi <mjambigi@linux.ibm.com>,
	"D. Wythe" <alibuda@linux.alibaba.com>,
	Dust Li <dust.li@linux.alibaba.com>,
	Sidraya Jayagond <sidraya@linux.ibm.com>
Cc: Tony Lu <tonylu@linux.alibaba.com>,
	Wen Gu <guwen@linux.alibaba.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	linux-rdma@vger.kernel.org,
	linux-s390@vger.kernel.org,
	netdev@vger.kernel.org
Subject: Re: [PATCH net] net/smc: abort old connection when peer reuses RMB element
Date: Tue,  1 Dec 2026 08:33:14 -0500
Message-ID: <20261201133314.21489-1-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <de75d515-59fb-4be4-b523-3ac3d44ce62c@linux.ibm.com>
References: <20261129001734.78551-1-bugs@stellman-greene.com> <de75d515-59fb-4be4-b523-3ac3d44ce62c@linux.ibm.com>
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Tue, Dec 01, 2026 at 02:09:51PM +0530, Mahanta Jambigi wrote:
> Can two handshakes deadlock here?

Thanks for the careful review. I agree with all of it, and I'd like to
withdraw this version.

A follow-up test on my side also found that a connection killed this
way keeps its send buffer and RMB marked as in use on the link group,
the leak Sashiko flagged. Together with the deadlock you describe and
the stall behind smc_client_lgr_pending, I don't have a safe small fix
for this version.

I'll wait for "net/smc: fix sock reference leak on abort_work cancel"
to land and then look at the asynchronous approach. When I send that,
I'll word the changelog around the duplicated element index rather
than the shared rtoken.

Andrew
