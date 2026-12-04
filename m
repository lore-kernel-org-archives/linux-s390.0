Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796350856;
	b=Ysb3EyK/J1KzFwb/Gg6UFD4Yll/Q9lwHvhaKIP3YEZjappAAe+/Jb95MKyAGfrbedlNT
	 bxEfFoqs975abw2akPw2/TwBt3hpA8ZTVKPDoze2+s6Ku2eZcQPivgHzG57pFxYuJxCmz
	 QsaSkRLSMQK7uxfCf3Xg/eoh4YkSX/QFaLoCugwDLCu1V1yQiEUSDVOulqFEGZ/Qg3pQk
	 dsRmb0vJmvvwjo3f9tnacLo50Fe8S3FG0+fQtgw9/L8qGqQVylldEyeEbBMttK7V3xRw3
	 FeK/UBksU84M9ZRmyA8JdxXXACrKMJyNbXNAtPDDmP48B6xDxP4KwAxeuqZvJjYSKOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796350856;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=ny75eUgLp4niMiD+s/c/habOYMMwppQ8MqpRitLiKrM=;
	b=oLv3AtsdPGYjJ2y/TTUfhgl9kCigxz9MLcFMU+YcMaySJpK6ekulzhhSUnw0RYx5hloz
	 corjiPDhqylRUxP8vr9nEzW8vyrjIOIt0pENWcgcl77xJOjvmUqRhkbyAqeqrtdM2k7XI
	 6lDvUjVT0H1xfz0Hi4tYTXzyzPxFvjN7Ff0qgk2rFMWGhMQoRy6aMb7S3rf75YBPNxTaC
	 ZeY+xKIKuTDyOe4hcWfwhuZNDcdS8SsFbjNWRS+6wqUHNYHMUSWPS3SrVNK8PstUITnC1
	 lIM45hiszt6UBkVGyJ47pU70ktrqTm2eZUNmkRSvjTy8mxu3OxqqsUoftjnUFtgiw5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GMnBMbev;
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 555F4606A68F
	for <linux-s390@vger.kernel.org>; Fri,  4 Dec 2026 02:20:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 555F4606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GMnBMbev
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-cdb2e0062bbso194668a12.1
        for <linux-s390@vger.kernel.org>; Thu, 03 Dec 2026 18:20:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796350855; x=1796955655; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ny75eUgLp4niMiD+s/c/habOYMMwppQ8MqpRitLiKrM=;
        b=GMnBMbevdKi4P8vrwScLz0hvjmcUSR1kE1UCHgSQYxdIMmraHnXNID3lcx+o3rz/RI
         dJghQvceTMTY8ea58idGuQnEJZbL61yMQmQceAKGa82RjyyPhFhXglHK5xk3o8fMPmL1
         Fz8WJHbQPMryJ52JpLMimBAzLNpXsnkUw7AoLbMgE7yBX3fIguC7YqCnVCC4JGKom8Y0
         rK/dktTYFV9n/6tQ4paDHTJWyDrJ+yUZKcl9/SLKceBn/Jaq1Edwk+CTkgtsPx8TjiV0
         YMxHfTFWPNahbYxrRslAdJN12GYlpYE18Xx3ajyWb6PuQlt1w1ursnZSA0SOtNRZtj1j
         H1ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796350855; x=1796955655;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ny75eUgLp4niMiD+s/c/habOYMMwppQ8MqpRitLiKrM=;
        b=dmPDoqq4FMY8tRd38VY4p1EXEt6r19kxIKVy9jjS8Mc8q3KxuToE4AdTNSGKECawLR
         nwqQdZHP5R0ndR6zfocwmFh/Lhbkhewtiv6k7SDz7Opo+ZKyzSRNq9nZqtX/hNo4kPct
         vSE2kQWpO6WZiyeXPQ4bYpChB8mVDvQ2dDNzI4bMlCkzW4eVuP435UXhLDtfIkofxI1o
         3eFZuqefQRBNt4ZVhx64OS+yZr80hPXkt2FR+/nq+m4dT9XHmAG+sV7Z/VvyOsvB4Tip
         KU9jKty8ormondKdTpEFfdKDWvrhAjVBe7EsMYIaUCHlKSlhQZZh1/SYiB7dXwTwK9ij
         HV/w==
X-Forwarded-Encrypted: i=1; AL+hErEnuyhioV0ni+RYMNvJRbVIzeb9egAeCm/7pzgEOffViJk3SqTjkODw0bo2IUydoyg2j6Zla6W84n0M@vger.kernel.org
X-Gm-Message-State: APuU4Z+9lSt0mT66KeqmsE65+7sE7wkzyTlwMHr+eY2CQCu21PsDhnll
	i+B5gf5PJyzjbi0nLSR3PW1KrMVGFCuwvXVa7BhZ7qrx4naQJ4yYaNBh
X-Gm-Gg: AZFdTZeMjcCxmV5j9M83rsFkiGe6gzAOazHttB5L6o0FpYJjktCCb34sDQ9Pz57yUaj
	Nbd4xD1+3aURiiSyNNFhdc/aTx/FQFSQ4a64RC4V0nRcs80G5cLXXtQPY0fS5MsRklp8oY/spwF
	8tgkvRwv+tvY04Clqkf6bOkzbCCcdseh5ajUD5ouzhCCfvOvOB/vVelP616wpaqp0cKNE57pkMb
	ig8cgdvZM63kacIfsPCPA4CFGaYLRTiMowGIkC2JA9BpNOE6Y6dtwPuou2vsT2A6tWyC5mXv3zH
	gfnxF6HkkDwYXtmeHGwDcl/r5tlwuBLyUcakbF54FLJa3OamNqufbFJS3tLnI/mDH54/Tnep9dN
	kSID8X3khlYzhfaIBa+a+CPV5Zf9V9CmWLs8gUZcOkm6quSpuAmYCy6A7tWDqLlosQuG9PLp1S7
	i4T+vXgq25yOzGdoFky5jlDNmwclYnZRD52ez8woL8mCzsSHi053MRaJ6PAbvw+4ZBYq8wLCJUD
	iaJlLscDGnFPhdUU5q1OkjOILUx1REwOiPBCNPpcZSei7liHVNKL/6kSp/X3/UhoTiCMvrfIPMT
	4nLxYDkpgEfS8MNWzG+HL1oDuDHvMB9yT/nLB8vFnSTTlocmarhkL9WKIQLDelu7GHq0B66yP62
	ncPeMyTiG2e/Ba90=
X-Received: by 2002:a05:6a21:9182:b0:3e2:8e5b:2a8a with SMTP id adf61e73a8af0-41561939c27mr642229637.31.1796350855299;
        Thu, 03 Dec 2026 18:20:55 -0800 (PST)
Received: from 1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.ip6.arpa ([2001:df6:11c0:e720::1])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1237dd9c1sm375442a12.22.2026.12.03.18.20.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 18:20:54 -0800 (PST)
From: Qican Ma <goonsomeway@gmail.com>
To: mjambigi@linux.ibm.com
Cc: alibuda@linux.alibaba.com, dust.li@linux.alibaba.com,
 sidraya@linux.ibm.com, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, horms@kernel.org, willemb@google.com,
 linux-rdma@vger.kernel.org, linux-s390@vger.kernel.org,
 netdev@vger.kernel.org
Subject: Re: [PATCH net v3] net/smc: serialize clcsock release against CDC
 receive path
Date: Fri, 04 Dec 2026 10:20:46 +0800
Message-ID: <179635084661.26810.15769092303917006209@gmail.com>
In-Reply-To: <1bd7af43-7043-4263-9d2f-15c6d6318c9e@linux.ibm.com>
References: <179610581608.84222.8603821461741221796@gmail.com>
 <1bd7af43-7043-4263-9d2f-15c6d6318c9e@linux.ibm.com>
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

Hi Mahanta,

Thanks for the detailed review.

You are right on both counts. I verified that 46c28dbd4c23 introduced
the clcsock->sk->sk_shutdown write into the tasklet-context receive
path, while b38d732477e4 predates both halves of the race.

I have sent v4 with both issues addressed:

1. The Fixes: tag now points at 46c28dbd4c23.

2. The patch now closes the class rather than only the CDC site:
   smc_tx_is_corked() guards on conn->freed (and a NULL clcsock check)
   before dereferencing. Since both the writer in smc_conn_free() and
   this reader run under lock_sock(), the access is race-free; a dying
   connection is reported as corked so that no further RDMA writes are
   triggered while teardown is in progress.

I will also review your clcsock lifetime series; as you say it is
net-next hardening and complementary to this targeted stable fix.

Thanks,
Qican Ma
