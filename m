Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796239968;
	b=LYJyyf6wmw0LnJNefqdUBdbVHMXFT6SrUm0T6NJJ81L3qGL2RgHP9iIzZivy9erPWGb5
	 rHOpsxT4t0PZSSPVf1kguBYV0QPVfCSiKoXozKUPnYPVR3GPiqluQQaOZtYaeHy7Gu+YH
	 7Dy3Fbw8A2D9Ss33wTahhcR00he6fyIWxh+QAf7N3fbYirikj0xhUJfq4fQZR6a9/W88n
	 yBEH1BB/BfH1iB/ODm15bORsOaFHo1veZVSvJeLWtd9fFE/8B4fTXbJ86Rz1W47/NUdoi
	 CmRhKo5t18LvleGZXDa2pC5C4xhMEFad8M1+lf/HDNfFASEL/7N81o0XHkLqfOPB2Lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796239968;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=o2lRt5mmts3OZZR4IFJyMbRs5czxlXd+yQRHV4OlKt8=;
	b=o+RbLHzEVoMwUkY6m1NoE9OiiRelKME0hfYaa309AoQsIAuXHi07TREbjZXZ4hkTl+Hk
	 4fFM2u/os8GSnU4tnwXszGIIL4lMDznNQCe7vgt9QsEwVa9DEWwDO1reuUKsYwqH3StLq
	 FjzNaTLJaouFKNAoMyflH8WiMrQeokfwnWb8aTHA+HQc+uReXlbrKmTjCpL/9AQK0zWnm
	 lNnAtWba1nwbVZq4HOO1KGM/d6dfObyPAFALJNJI3TY/MIY8LOjV/SGNoWbL/x9sOKx9V
	 cfK8fRH+O4x3/WPc/e+sJ1sIrDNaH5DPmHPJi5bu7ogPrqO2yLNmL7qbtAfOFn8x8Ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=LeVCyfr1;
	arc=none smtp.remote-ip=209.85.222.176
Received: from mail-qk1-f176.google.com (mail-qk1-f176.google.com [209.85.222.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8268A606A32C
	for <linux-s390@vger.kernel.org>; Wed,  2 Dec 2026 19:32:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8268A606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=LeVCyfr1
Received: by mail-qk1-f176.google.com with SMTP id af79cd13be357-94958650b09so1267265085a.1
        for <linux-s390@vger.kernel.org>; Wed, 02 Dec 2026 11:32:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1796239967; x=1796844767; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=o2lRt5mmts3OZZR4IFJyMbRs5czxlXd+yQRHV4OlKt8=;
        b=LeVCyfr1JlGW9RqfYj5Ktb1yH6oERvaVSAGTsgDep+4XvqYAsOL8xppqbeThcJXifN
         LuMVFRjmeipCRvT1wtD8SJL79EZFs1EL+ssH4+jGqFo55+7gT7RhZO55d4yvaov/3NFq
         5kAr7dRxLsOjTv/eUfYaOhOGk/KjHVXPTxc/V6rImVhLzwX8gAC1yfelYxYskW/ORAJ4
         O/QAI/XCc/WiDkXPNS7BSizX/YlAJHqhCFOHg95sdsGR5heS6yasAT7nLjyn/nG8CWYU
         mMa8O59i25h/dXuiEwPx+F+jRZbSxEk9pSVhd8YBI+IbnO66W8q/J1tZouMO+JVBQuqN
         taJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796239967; x=1796844767;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=o2lRt5mmts3OZZR4IFJyMbRs5czxlXd+yQRHV4OlKt8=;
        b=MQv2Bl3z2PaWAYtX6LQ/0UmqSx038g4KmvnOP7kYwymjZQt6qvK12122ew6nUBRv0d
         DaBySPy2Cw2LEb7wq9gct4cHJbSg5szeMhSIImb+EgWQehpZIFOeq1W5+IWwzNQwl2uv
         CVGervKnmcXRXAT7ufRX3oKv5+C97bd1mjq3wv7FhOG7Xr6XrL7yjXhWtTiXlfFwHgyP
         jZbe89RliC4TKT2PTQbRhtS7nnfZTaFhcoFSoohL/Jl2KHLR4GL8pDO0lPoXFbLYr0GC
         JIcsDT4fKnLnH5sLMQF9CD9Cigs1Kbh5lzuFTXmFLqNGXgisoYskLiVFrclxBnGm/cJO
         IKsQ==
X-Forwarded-Encrypted: i=1; AL+hErEx/ppIdN2yPihz+e7kJG/bWuD3Ywh7VJrlWsZ2VPbKFysY7Xmyh95Zevep4PbK1Ujy+5Ef0IXE4s7s@vger.kernel.org
X-Gm-Message-State: APuU4Z9GipPyxBrfxQQ6CnFd08XuKvVqbXWA9Ifx7C19mWhxQnBh9Xna
	bGu3H8wwkISR+KMSdTZ2rkKSFtZbjCVeM+D+38ti015tl1VCXsfBKt2BfoXdwruQTOs=
X-Gm-Gg: AZFdTZdv7X2Mou64JVSc9SwZVsR7+tjR2u2pf3v1Ap8/OcltBfKV/ZHVIo0Z94mezT2
	uAZWVCAQAKAJhrEBs+qpx+DNUi9/f5EONlxdD9pmCkOXFr7LfqIpuNASdtTTsKkCmmkTo03/ZGI
	0wA+1oxp76MQFED93Xh6osnAfkv64lO/6Sea8v1EZqD01X5ZdqrIKQYtp6Tq7VmhP5MsWJzHYwn
	x01DDoDhpK3yR7RgvOWp61h+YlpRbZw8zqkIzCL+Kc1arYE/E3B/wvfapgmpdhjpDi7wtf8PIsE
	pKof3QH5QIzZOIZL5BAhQ2mK3Nv7bwKuKQ7IRy2Lxyzrddp526tPpi+SnAOPAWO6tuKgv/8i0FK
	7BvA3wJbn/UIpOdVnWzylFwuQvanWeHd3bmQqWYnX5iHcYKZnIPUGS8VDsGG/bkOtdG0rmmmuyt
	Efwu1Evd69nIcmHMk5V3D/bchT1J798tpkv/MLNpXiYgjQGC0jaQWMA75UWt5H6SAgA6I4+wdsA
	a64b6beHHTzulSLBPrB6H3DVJAesNioDTsTjlCq+wKMBXnXSuWiit0nbRGkHpHV50erDR/6D3JY
	2JKjKlPX7jria2Cj07Hdedpnen3k/mdxHZVX64u7HhatcdFou2+l9d9Z3mVIfNQHiZHXfertAZP
	w
X-Received: by 2002:a05:620a:700e:b0:949:735c:90c4 with SMTP id af79cd13be357-949bab1df97mr7322622785a.70.1796239967520;
        Wed, 02 Dec 2026 11:32:47 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:9fd:9761:5b78:f32c])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb35005dsm3164978685a.11.2026.12.02.11.32.46
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 02 Dec 2026 11:32:47 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: Mahanta Jambigi <mjambigi@linux.ibm.com>
Cc: "D. Wythe" <alibuda@linux.alibaba.com>,
	Dust Li <dust.li@linux.alibaba.com>,
	Sidraya Jayagond <sidraya@linux.ibm.com>,
	Tony Lu <tonylu@linux.alibaba.com>,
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
Date: Wed,  2 Dec 2026 14:32:46 -0500
Message-ID: <20261202193246.88423-1-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <bc163edd-c8e2-4fb9-97c6-1a903b47089f@linux.ibm.com>
References: <bc163edd-c8e2-4fb9-97c6-1a903b47089f@linux.ibm.com>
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

On Wed, Dec 02, 2026 at 11:14:33AM +0530, Mahanta Jambigi wrote:
> This patch is merged into net-next tree.

Thanks. I took another look now that 34d30f9e1f2d is in net-next. The
reuse still reproduces there: with a peer that repeats the first RMB in
a second ACCEPT and CONFIRM, both old sockets still sent data. From
reading the code, I didn't find a safe small async version, since
abort_work takes the old socket's lock while close can hold it and wait
for the work, so I'm going to leave this one with you.

Andrew
