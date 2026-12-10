Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796924506;
	b=mTItYT2aWA7+I1gE9mEh2sIoJlEWCxbCoGL+xi4T2ZMI5SwVnsV81vyijlEux4Y5NVuU
	 aqWlP2J0OLxHhCKJp7jY6s8fF1SbzUOKebmFg9eEvWyya2dHxvyB8uNsU00eOdlnsxS+C
	 ahtkwqWG5NLcNOs8PTgRNZy70zU7LGrQnqU/3c2VUyRY4rispUkrIUiFrCsjH9p0ys8Rz
	 UESZPPFIChJim9fRhHYJU7IK/Cqh3nGBudlqVXv8CiKSgabuoa2pQBW4zCZRr0mVJZfOJ
	 8d3VJu9Bz9zHgJSdX4YJeHXOV5MEmNkUNXDhR+txJ2BfnCV4qwl/j9zn9HjU9lO/cmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796924506;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=gMQALmJC6ayQ6m2rK+5M7EJ3ibDwd9+AdUKxpuMfXe0=;
	b=bzGva9KSxTqlE02ll+Znu59Si88nysryerS6Tx7FVCoNryWKbjXJIQJqVk0gmpGeGjjo
	 fYmLN0211JHTS5tcUfjEjiLAyQDugkYXVzYfc7Z3Py0hDC0A3aaauF1V6bKcIpJh1Zl+O
	 2cBb5rbbiQKOF0F8+9HaAlAxynrbmeh4sHgwjeYW7SkhW8txfeg669uq2KA5rsnsRbaVk
	 q/FELl7EHOi9ARkNdnsRiCway6MhSdYwq8tEPByTF8qH9hOVcfACX5QoKLvEsKZW8Mpu/
	 Eu0xfcP0i/xurwd4m+ind7vyHiN+tG94vvZ3lbFy0u5pb4Gzt6P+Av8KfL4THq4QdGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arndb.de;
	spf=pass smtp.mailfrom=arndb.de;
	dkim=pass header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=e6sxDK18;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=TpbkssFk;
	arc=none smtp.remote-ip=202.12.124.148
Received: from fout-b5-smtp.messagingengine.com (fout-b5-smtp.messagingengine.com [202.12.124.148])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA47E606A689
	for <linux-s390@vger.kernel.org>; Thu, 10 Dec 2026 17:41:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA47E606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arndb.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arndb.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=e6sxDK18;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=TpbkssFk
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfout.stl.internal (Postfix) with ESMTP id 007961D00158
	for <linux-s390@vger.kernel.org>; Thu, 10 Dec 2026 12:41:44 -0500 (EST)
Received: from ams-imap-03 ([10.64.2.23])
  by ams-compute-02.internal (MEProxy); Thu, 10 Dec 2026 12:41:45 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arndb.de; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796924494;
	 x=1797010894; bh=gMQALmJC6ayQ6m2rK+5M7EJ3ibDwd9+AdUKxpuMfXe0=; b=
	e6sxDK18K+fQlkl9KfMQcDEppBWOqFvaAi2O3kkwOTkXjyeoJvYEcRY3tlzW2R22
	pXk8hBPBnYkOh82++W0kPTceHgXsXUM4tGm6RCM1jzjA7EMJbQeCnvs6GMGfWCQK
	DAZBJyuCaG/oy20LRnZkFu4EC0iWbR6M4kl7wRuMWnv7eQE+6lts8l6LP80DGort
	Ygh3HmK4sJLPGt8qvDOTbZVGXK++4AMySZEwFz9kHEFwknZsDWmY/kb8OzKrUIT/
	zu/RfRr7OMRUgbbbrvBjsWkwBmpHjen1rVpCo9+eClDgQyr28Sf1EaiO0PHEL6Yb
	+rxCKO5MDry/aEOh+Z01bw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796924494; x=
	1797010894; bh=gMQALmJC6ayQ6m2rK+5M7EJ3ibDwd9+AdUKxpuMfXe0=; b=T
	pbkssFk8m6hxWQVqB7xwiXqqQwUZYvl78mRGw0/m8+FOzP+Cjn/eaPdiVlMv+EVC
	mncN8oE1uf/LPNCfQ/aw9lGL/90RF+QJWQwsazMapnjdgbrxsnP7qccqqW7T8HZ6
	yCfXXJj7J08OXvksaQUsEr04ed834R+I3hVV3L/F2UKrBDnlA/X6XdqlZI0ddIQ0
	7F59X4tkfyHSO3SpVCT5AtUsaZpoIcsga777dyZKNOPy+cXa7SgvU33vlD3wmUzz
	9gjmKMvMTyAoOgJb73Po8JhY3u1PE+CIv+uph0Tzwf1O6UNrL844AG5RzzwQ2p3o
	n99gOeMUByLOCi2f15jTw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=arndb.de a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796924494; d=arndb.de;
	mf=PGFybmRAYXJuZGIuZGU+;
	rt=PGxpbnV4LXMzOTBAdmdlci5rZXJuZWwub3JnPg==;
	s=fm3:rsa-sha256:igRb0thLAqkkaJVcRAZJPZCZzy2t1pat9JXn7231FePHgwn
	MUtiSop5SGG2PDeZSaYpqaTDJD9/5e2sXTsc5slg14Cfn3kc/tG/5KPr52Ni3m8h
	51m1MiVdmoQ4igQaMkt7jLbmB+2L5F7IiPscJ1TuB6OVRUxqfHIhxScb0i+AyWna
	FDqZzIxEd5ASkW8F5U/9zw343Ru/6d/5sPMYQiNmDTwTzIsy5n4kCk6u8J6r2zHk
	hAZPfUYfoeBz0gbWDFVNKkuer5RKNS6qducOrkc9OTTDyh/9pak9FqTx998WHpHM
	XL3mvVgRiOyhZ2VjVw/6Q3jCWLEdmyiogLcQwEA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:n7wOwGq41KvuJei9x0mJ0+MLyzqDkhbwgdinrB+DuKY=:OJA+HmLxFtXFO11L4a43Om4FMtjyL9qmNPyla35O4LI=;
X-ME-Sender: <xms:SeQaa8rOnMsaGNeK8BP6hBIvkkxAC5ynvZA7nizS53ygLtu3oEw7BQ>
    <xme:SeQaa9dbVD2l6xOSCn2Wy9PLWSzxW__2bxgpABD2t4HWwCEziSx8IoFuhQVzGnLZI
    nzpcQyx-PGTk1yi9aJYzwz23unb8XxGw8f8ZbfPMvXy8euhm_dcB-68>
X-ME-Proxy-Cause: dmFkZTGR6kZ7v1YOTNd3i+VJoZ1bewD/OVk/y6h+zADjDEpYJEYqW7mjjGismmiImkurTS
    GDavRvoCYC/NyicnGyvTDzJNbSFhzWIN0Qe+mjzGquovsvnRGGFwF72TVZ7hhph+Ei5PhZ
    xxIKU06Gn3u3uABcO/8tk3wC1caNTr3xXPi5agCTHRhA91MhT4f/3WBZ7YcASsAWXhgNQl
    0fB0/esLDNyKB/n9u2q4es54ThIa32X/ezGCWaF9H8+1irGMsjE3AwfQz4XX5HUfHHTB1S
    1CS7j1i8kZtuWQw6Bbq5wULUWB+amGyEmfwKSVXTrgGw1M4Nul+HmybkJiUvz3mBFVAQHH
    gOsV573l0PXXEF5J179cGTo4/hTwyiE3id93imweL0t4GGUrw8Z0kvpsNUpslf2GjOCb9Y
    8BYdzIeQllLmpdHjnLzEiHjj4YthCKHEAssuPiFCk+L9juwSJGBUR6bb4XeHBm/l9s2K3u
    BNNm9Mdz8XCygBTW3e4BaLJjJqib1rWre6SmaSikAZjE8J1W6+6wxCGIuWkLg9UzCRRRwk
    nqS/XxYlDxB5wmz9SLJglS6F3ZSeeGWB4HPwVc10HwLjWosI0utMfQF3JY7ubIt6iD+1/R
    VPIosvTrMNgPwVNl/e3gIycwvGDv/brrD7xH1G8v2Rr6KITte+CfPhiTq8VQ
X-ME-Proxy: <xmx:TOQaa3BLpzfjIT5bA1qKCpocLrKYhmEMOq_Js_bRwglAzARz_ufcXA>
    <xmx:TOQaa4OX583tIEzyXTAaCt-7v9tCldzdbTlmiaVOUhF4BnUO1OBE0A>
    <xmx:TOQaa5PnPhGwBhg6ZhkFCvJiJl769kocBIXxKm_5Or7Sp7_RiEfGsw>
    <xmx:TOQaa0tHg24gfwzSoN578zefZjFz8YnhRFqhXjYRSzzzuBjw1CNA7Q>
    <xmx:TuQaax9TqKKQoW-D-MCqUwIh4aiSxWznTO7eTK5JvTmwXKIxwwZgD390>
Feedback-ID: i56a14606:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id C351C32A009C; Thu, 10 Dec 2026 12:41:29 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AxCIM4loqCzg
Date: Thu, 10 Dec 2026 18:40:08 +0100
From: "Arnd Bergmann" <arnd@arndb.de>
To: "Robin Murphy" <robin.murphy@arm.com>,
 "Sven Schnelle" <svens@linux.ibm.com>, "Marc Zyngier" <maz@kernel.org>,
 "Mark Rutland" <mark.rutland@arm.com>, "Joerg Roedel" <joro@8bytes.org>,
 "Will Deacon" <will@kernel.org>
Cc: "Catalin Marinas" <catalin.marinas@arm.com>,
 "Sudeep Holla" <sudeep.holla@kernel.org>, "Ard Biesheuvel" <ardb@kernel.org>,
 linux-kernel@vger.kernel.org, iommu@lists.linux.dev,
 linux-arm-kernel@lists.infradead.org,
 "Christian Borntraeger" <borntraeger@linux.ibm.com>,
 "Hendrik Brueckner" <brueckner@linux.ibm.com>,
 "Ulrich Weigand" <Ulrich.Weigand@de.ibm.com>, linux-s390@vger.kernel.org
Message-Id: <53949b15-1a97-4612-8d6a-c2084c736733@app.fastmail.com>
In-Reply-To: <15fbf9a0-b6ca-46f8-aabb-49bd06494244@arm.com>
References: <20261210144240.351272-1-svens@linux.ibm.com>
 <20261210144240.351272-4-svens@linux.ibm.com>
 <15fbf9a0-b6ca-46f8-aabb-49bd06494244@arm.com>
Subject: Re: [PATCH v2 3/3] drivers: firmware: add ARM on s390 accelerator driver
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Thu, Dec 10, 2026, at 17:12, Robin Murphy wrote:
> On 2026-12-10 2:42 pm, Sven Schnelle wrote:
>
> As far as the rest of the driver goes, the lack of any kind of 
> synchronisation is rather disconcerting. What prevents TTBR0_EL1 going 
> out-of-context while the accelerator is... accelerating? Certainly not 
> SVA, that's for sure.

The st64bv0 instruction in this case is safe because it is executed
synchronously and there are no background memory accesses once the
instruction is completed.

It is SVA in the sense that there is actual hardware using the
process page table to access its memory transparently, but it is
different from PCI SVA in the way it gets there, in particular
not using ATS or SMMU.

      Arnd
