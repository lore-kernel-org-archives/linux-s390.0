Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798728227;
	b=D1YzUXpd3otJ9oWYAKjyeengZwTehDYkbo14nPcXL9YxGHrYc4OVR86wiY2oqpnAjcuk
	 YcaWsp2DGecYLAQu1hO1NC2foywOwkYKBIFEuAO5UQi2nnRMSi39oK9bFNDNPZcj9mb97
	 reNMwJDgptis4HfGLdKPdRmKuc5s26H5szotxGg5SrnwKpl1Dh8m7/+Ck67JlwyyQOm5v
	 M3PmZ0z66AuQRbekxHDD6rQvR6Ab8QWXNu191r04NrVZSNF4BFJ0x1Fll+vBZAx8xuZhF
	 NdY8Mph2pV5sH3XXyCMlWphU8C/hc8F3y1Z87bNVyVPY3oDWLtiXqsjTsJaDAj8z/nA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798728227;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=aNbtNNqfVqeyDe1h3wWk8Nfd8nmyi40BnxVu9QZk0rM=;
	b=VYUnRqzkhTrI+Mnt5akZkZanTcpdhEoLw9yJ0pQga6HupLgTnFlESCRxJAzWYBI9DOH5
	 t4Te+0Qf9IDORymAfvJwEMse65dtyKPca+JdLlV1YPn/PxuXFxd3KcPaZ47N754E3hdew
	 Mo8K/RIcRsI6PLcgqep559E7r4XVQp/uoZBSIrs7seY6ZDRArAQ9fo/qVnHjzd9XINyDQ
	 VMGiuXuvZY1rHvs+gJmlh4qmImn9Mz8L0IXDXZ8Ix33pSUorom0t3te3znn5N0flx2nis
	 kjEYnKXK5HNoGXW+xQ6Xi/NNkxjvcJ9IeNdaPio3JPo9rrV43QLIoQrkU4i9v1PUSug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XaSDQ66X;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7680606A31F
	for <linux-s390@vger.kernel.org>; Thu, 31 Dec 2026 14:43:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7680606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XaSDQ66X
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8f2384e6587so3240298b3a.1
        for <linux-s390@vger.kernel.org>; Thu, 31 Dec 2026 06:43:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798728226; x=1799333026; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aNbtNNqfVqeyDe1h3wWk8Nfd8nmyi40BnxVu9QZk0rM=;
        b=XaSDQ66XthZKUQs9+cVX19h1aZHOnvbDB4n3uElyBbGyrrmNJAFyNv+4jBY6GvsMA7
         mgL9Ez+oAea8fdzrIMxuzpBZK2BGNI7pLmvAZVRWIjWP38q06+vIFMlsuXwRzqc7or9m
         tbyjgXjYedJ56k0ZF9UDWT+IvnVgr9dGWHuJxIvXkj09ywOVRDPP8cl9PiPyEQyF/5pu
         vppf2PcLuFhOR2AiHeR3ErK7DWCbVNpBxPhGjsIwg58RZAivPdpw1UzBBL6xA3M0IS2Y
         ETkHKc+b9bf/7HlGSafw11uU1c2M8jA9iSjhyR6SJKEUtzPb+VgUqkgv6X5vd4Uqu5DC
         +NFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798728226; x=1799333026;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aNbtNNqfVqeyDe1h3wWk8Nfd8nmyi40BnxVu9QZk0rM=;
        b=1NsgkEL9UVvSS0AicjLrDQHjRrbBi6vV9sYucjNnEgEU+X3KSWPDRNMLhO4KmIIbqo
         dJYdRaSlkuQFxj0BGQwnzGskQNDITvjmpc7CMxdqTvMgTATcNBdRg6cRnMyx01StVhOz
         vkQ+dzVYaz3+ZTCAJC7NaalQmlVFSqbWQHSYxQ5l8LPgPhyrknAgwObgv+PofOpLam1T
         e3mFCpU6g8y+PK81gwAW8ef+3pqOUNLdRw1Zl0QwpWjJduXDzsSmEYd4pQ7yJb8QyI6T
         mi+aI7oi97xi183PrZwKNhEov/gCxdD307ghfl0A63puxcFfuR9ceO1iWaWxs5F/f1Cj
         MHAg==
X-Forwarded-Encrypted: i=1; AL+hErHCoUsEclEVuRoZeJqjdrIbHwMycDKHG+12+I2PKGX0q6b7okNkyw4MMQun1m3ZthlMIcl4H7zIyxc/@vger.kernel.org
X-Gm-Message-State: AB4q+uEkh5dQYLhk0pMe1v9B1qkPbaFUL0MwBzxqEpaFTka4do0xGsPz
	d+Ks99pbnmQIO5vCbHDxZgUfFbxkiTAMmzws/2Hv5CB+2b3QBInTUHzF
X-Gm-Gg: AZFdTZfyKH3Y9g6t4j/ij0+e9VNJ+clACga4JK20qo/Kxz8wli0A5z/mwL6VKJPRXPc
	2SmcMx/gIzwC+cItnRSxE7FLFLeFTJqJrm3avVzOZHHn4/nn75P8Yw8dz9dO1kj0bBPw396cuNj
	N1gO8nT6JtrQkyv4mE1D8eVSWA8ciSDWUV2hsLP/kmt3VxU5WoGg5cCJE0JEs+QKoUYp8TjgtAf
	qDxBpyaDhTJOf56v2N3144om3Oy9EdECL3cASMT6l2plFux3kj4JL/gRvO6YZ3Tp8IbyueFve5D
	aUCVQLHWL4txTh9v399kmU1jVPHBVeKOzWKNDZ/8b4gngWtYBRMB7x6BotywTKz6BfNL4UxNNTj
	TGIKy2VZHoE5ofk11csHIsN3IrgKsaMfqEsdL3tltpH4FPIohJ5eqC+oIBOwSdvZJ2baHYPzvfF
	2hJIMKWkTDtXMrIfFJ0cCUtxS8VV4ag9rs1D1/S6JLxGb5ijQZp9qIke4qAT/gsKmudVJQdogBc
	AVDQwBKGmatX8JN+0W7ZjQ6lfglAtbsQjyQ2GcBP/+b8SH1D5ik2j3BoovMyL7KNJ/1almepkbt
	Myaw1yp9Hj5YZ/x4MH6jYNz1CK4f8AUQqpNbxs1YrYRQKvtZsE/uWpmByaJZvDJ2xYzhOuexiHv
	mme01KxXB
X-Received: by 2002:a05:6a00:f97:b0:8e0:89a7:201e with SMTP id d2e1a72fcca58-8f274e29aa7mr27236017b3a.52.1798728226125;
        Thu, 31 Dec 2026 06:43:46 -0800 (PST)
Received: from DaejunLaptop.localdomain ([112.150.6.156])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24628b576sm27501477b3a.44.2026.12.31.06.43.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 06:43:45 -0800 (PST)
From: Daejun Park <pdaejun@gmail.com>
To: houwenlong.hwl@antgroup.com
Cc: seanjc@google.com,
	pbonzini@redhat.com,
	mingo@redhat.com,
	mtosatti@redhat.com,
	avi@redhat.com,
	vgoyal@redhat.com,
	borntraeger@linux.ibm.com,
	frankja@linux.ibm.com,
	imbrenda@linux.ibm.com,
	seiden@linux.ibm.com,
	gra@linux.ibm.com,
	hca@linux.ibm.com,
	gor@linux.ibm.com,
	agordeev@linux.ibm.com,
	svens@linux.ibm.com,
	nsg@linux.ibm.com,
	freimuth@linux.ibm.com,
	maz@kernel.org,
	david@kernel.org,
	tglx@kernel.org,
	x86@kernel.org,
	shuah@kernel.org,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	hpa@zytor.com,
	dingel@linux.vnet.ibm.com,
	kvm@vger.kernel.org,
	linux-s390@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	zyr_ms@outlook.com,
	daejun7.park@samsung.com
Subject: Re: [PATCH 0/3] KVM: Don't treat guest reads as writes in the async #PF worker
Date: Thu, 31 Dec 2026 23:43:35 +0900
Message-ID: <20261231144336.444400-1-pdaejun@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261231035628.GA98324@k08j02272.eu95sqa>
References: <20261223-kvm-apf-read-faults-v1-0-6264215e2c1c@samsung.com> <20261231035628.GA98324@k08j02272.eu95sqa>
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

Resending as plain text, the lists rejected the HTML version. Sorry for
the noise. The question about a Fixes tag is new.

On Thu, Dec 31, 2026 at 11:56:28AM +0800, Hou Wenlong wrote:
> For a read-only memslot, kvm_vcpu_gfn_to_hva() always
> requests write access and thus returns KVM_HVA_ERR_RO_BAD even for a
> read. As a result, KVM falls back to synchronous GUP before it can
> queue the async page fault.

Thanks for catching this. You are right, the series misses that case.

> If you're planning to post a v2, could you include it in the series?
> Alternatively, I can post the fix separately first if you prefer.

I will include it in v2 as patch 4, with you as the author. It changes
the same kvm_setup_async_pf() arguments as patch 1, so it is easier to
keep them together.

I would also like to add this tag to your patch, if that is fine with
you:

Fixes: 4d8b81abc47b ("KVM: introduce readonly memslot")

Have you had a chance to test it on x86? If so, I would be happy to
mention that in v2.

Best regards,
Daejun
