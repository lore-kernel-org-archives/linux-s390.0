Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796044555;
	b=hd1s9CIi7BFHseZYw6CgFo/pbNkKSW8h6xuPho0zoHtqZjT54EChrHwZk96l9N7+A8T1
	 +bpoinWU6mDDgtZaqO+jnTuUpZiaKd2V0uBQlQFUGEsQ0SboG3UdhitpzyerKVLiAW8Qv
	 kPhdHCCT/Hn/VAbjOeJ9qO1n/PYf9PDWu7TGMT7KuKB0MhXzY5fhHORJH49mn4j8sW1wu
	 WYe9U+TdvbenNSAHHI5iMgAKHqcrG/DnhSM0HzLWveeDC7dbuv/65U/OnCHyPAKNYLb+q
	 ID3HCV0zZvdou8pJnG9NFr+B/X99+5Grbz/su083keGxu/9bcLek2RQlAGFfhqBf9fQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796044555;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=O66PeBSm+iwUCTeXO0GOgveqYkPVo8gqRTxKoFKY+A8=;
	b=diyDfbBzorXnncB21YByZWFrzpt2drlU2EVHg2U3t7zeM7qwYkbPABgbSYbNX3c0I5n/
	 RRf+ZgY+ILsGUMlxWrialLmbupYlzXVEAp5gG5+wAg5s47UQXM+4+zo8sowofaNbsbZtw
	 oYJ/qo6crACkdv8YL29vblVsIh1h5zanhX6uWmD69qjJxUd3nO8NGbjCIqZNCsfuVxl46
	 f8hxHe42FqUXaEEdJGQP9x09rTJbgFiVEb6rFKeFsEXmRcvB/YQJjjzuTEuXjgZeoX2wb
	 smhR49joFKYdJ+lL3Axt4Rf4nh6zkdZ9aZE5ndwQx8kM6EcFBMFdU6MfWfdnNNdrXnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=k5QBC4Ld;
	arc=none smtp.remote-ip=209.85.160.177
Received: from mail-qt1-f177.google.com (mail-qt1-f177.google.com [209.85.160.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6ED0B606A32A
	for <linux-s390@vger.kernel.org>; Mon, 30 Nov 2026 13:15:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6ED0B606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=k5QBC4Ld
Received: by mail-qt1-f177.google.com with SMTP id d75a77b69052e-5361e313e63so147698881cf.3
        for <linux-s390@vger.kernel.org>; Mon, 30 Nov 2026 05:15:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1796044554; x=1796649354; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O66PeBSm+iwUCTeXO0GOgveqYkPVo8gqRTxKoFKY+A8=;
        b=k5QBC4LdT6ydJFQFyZUxwEa1NHr3rx1eTB80puLHXYT9S+BcMsqGJNoBTCvX4IR9eR
         ZiTT+Qf1vqb0pckBYgk6uhyXhymineW8FSZXdXLHSwS4TLOQyXhdaqbT+y4mXgOQ/zSl
         iZLj0OsDq+saWlQ1RT9lz588O4/dV8z/yxnqmZjvlL+UIq7TMAiw88VH2DM4fIWVcbLZ
         GTXWhAbB7ljACH21bq53tkY/ImDNvv9bUHTbTlhvTVkbUJ8blEWpvcGw09mjI2fbJy4i
         gJlZyCh97OEMSa04i1y1Z3hmiY4r4BZERlIzFVUiDSDu2fqLoVli8gB+nf3qDmXEfhkB
         3sjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796044554; x=1796649354;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=O66PeBSm+iwUCTeXO0GOgveqYkPVo8gqRTxKoFKY+A8=;
        b=qAyNyxQLXhuLdbs/FerNLYEjd8RZMjHHefn0xFQcrXyjL/2BbwndRqAu2kOIRvdvMY
         Dr5yiAkzdUvkclrj6zPOx0Gw/+V2WF2GVUAebj7fRxs6Njk1hpGeRcDeXSSR4XRMoapt
         FyJf4UPYeFWVWL6bpIwJXkbEDSKGqssTgArf4crsu8fJbdApAeNlH6NObqyZRxv2dEc+
         W6hvD9cur2Qll85CwqsW7a+IW6mFctRHOrwcEACPoA14nI3NhyCri4h2I/IggP+6iyeu
         nf9X6voVZvZHLrY9RRj9TA2lGwzX13C1Z4yEpDex5BPKm5coyCnO553hpXBfmoTGBoBa
         3nOQ==
X-Forwarded-Encrypted: i=1; AL+hErE1lRKkaMHa0jtnK8nEDZwnzBAywrnRZ/racAtNF+D9S+aQ8nC0tt62Ixn5rRkqR68Wi5R9JbboWhlg@vger.kernel.org
X-Gm-Message-State: APuU4Z/YEEFsV/Gx0e1+pK+x6sv8gA73W6NotFDYMmc5q58BZHlhpBNa
	wn/W1IH6I9bQZtvnL3BaTAR1WT357CFfVmFkIHIvLyXRDJ3+2ZzHlgVW3RPjMrrbJro=
X-Gm-Gg: AZFdTZd2CNzPNDJJJFUE3aCCIeVHkRQZIGkPN4aVxJVpEeLv/Nw/NVqp9dVzd1nA/jz
	gZajMg5875IcXty+KUAu8BCEGeZJ0FbZ7ajX2h68PXAiVoN/Oxs+lpbbUQkIWOrqey59appNvPY
	cB7mOUAVU86SL6pMFb1BpgbTJQI3867yIHzynWJx2i4jWKBZ5fO77Km48ecEA2v1CS50nO/Yudv
	KuoJdre0rOQ7uVu1cXzkDL2r6UnXBdawv+s9qS2L2G46PwlTIrGNQONbIO13fAn3ZKE9WBmVSRH
	yo2MCMq7UBFMLiVYWg8mYFRk85q11vmka5jdMxXfPUUO4GxcnbXJFAUBihdwdsuD6zWCfYetlxn
	8H3p4IyUTIPvk0eASuH4HxQOCR2nKRkUXapeMLi+PaaCJ5zYW/v6KTlJ7RuL//zXrQ4ULKpIe0V
	RynJuqxlr+vZ5/G6vZBZVnrHwpt16EoE9JsUD9BG9cX5Z1LDZfs4b3QK33r5kAuYDwe5FI6092g
	CXISH4X3GuM//WrXXHaCkrDtgDZPSxsXSGxEukIAXl1Rbgh5l0C+DS88cD00bay+voEo2DRH4yI
	woIwHqlJ/0XBHHFNYV/q+S98Xozp0tZ+bWxrbfG70gEwMRgpspYBDn0GO0bmIeMy02HjqsOJEAh
	FLArPRF9DtowvP0RE9ndbEyY=
X-Received: by 2002:a05:622a:2297:b0:535:a5fb:6446 with SMTP id d75a77b69052e-55dcd66266bmr235145961cf.64.1796044554204;
        Mon, 30 Nov 2026 05:15:54 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:c430:30ff:570a:a90e])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d7884b5e9sm283814781cf.18.2026.11.30.05.15.53
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 30 Nov 2026 05:15:53 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: Dust Li <dust.li@linux.alibaba.com>,
	"D. Wythe" <alibuda@linux.alibaba.com>,
	Sidraya Jayagond <sidraya@linux.ibm.com>,
	Mahanta Jambigi <mjambigi@linux.ibm.com>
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
Subject: Re: [PATCH net] net/smc: cap ADD LINK v2 rkeys to the receive limit
Date: Mon, 30 Nov 2026 08:15:49 -0500
Message-ID: <20261130131549.25764-1-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <awzd3U0ESwkeze_F@linux.alibaba.com>
References: <20261128191730.30196-1-bugs@stellman-greene.com> <awzd3U0ESwkeze_F@linux.alibaba.com>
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

On Mon, Nov 30, 2026 at 10:22:21AM +0800, Dust Li wrote:
> How did you force the connection to 508? Connections in a link group
> are supposed to be limited to 255. Did you modified the kernel?
>
> If this comes from a malicious/non-compliant peer bypassing the 255
> limit, we should look closely at the receive path.

Yes, I modified the kernel for that test. A test-only change set the
count to 508 inside smc_llc_fill_ext_v2() and reused one real RMB for
the extra entries, so it shows what the writer does with that count.
It wasn't 508 real connections, and no peer sent anything unusual.

From reading the code, the 255 limit is only enforced for the server
role. smc_conn_create() skips the max_conns and rtoken bitmap check
for a client link group, and smc_rtoken_add() reuses a slot when the
peer repeats an RMB rkey and address. I haven't actually run a case
where a peer gets a client link group past 255, though, so I can't
say for sure it's reachable.

If you'd rather fix this on the receive side or when the connection
is created, I'm happy to rework the patch that way.

Andrew
