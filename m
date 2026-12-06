Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796582732;
	b=lkT2MBQrTwUguq607r1xkchIytUUdEtS8LUdnWfFFDhJXKgO1UE+FeesXdURA+2qLVm2
	 tIL1WlfhQxPYk3cWRK6HDNGsZBKmepyvUhlMhVoQUZndbLATP+Cz831s5q+HhShl/vN95
	 WA0bR5T0500b7/8UNhQgbHY0Cln66+nMTjqpBDE3cs3D8lsvPLFBwbtL8ZGlrOmyNou7U
	 XC4UT0Gc3U5FQfCP/Ay3QwnnoS8XvjJiygcJQEj0sUVRTnugIaKLFqMhaRebSZCHoKBC0
	 90VZpeplQoEY5cfES4KI49qEj3Jovj0BXvJ9LWngU+sBDll44tAszDeEhTG6K2eX1WQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796582732;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=oE9sKdw+zeIH00hHxuLTfZPwgo9zIghZ1DRtF2yyHSg=;
	b=Fm1kzfqTsGnzQkQ4UfwvbGdY79zf1cBoF3YtLKjNwJyb5TDk7lkAJ1d2muLT0/uGrzV3
	 uoJ5oUyhlHLRi018LISij59cZ+XC2S87lljjQ3X7tqGu+D8qGGy57UqjopBUaf8on9K9y
	 SvCvtcCFshTKUzeaUNOuyzVxd74dogdYiIWkDszYYA09l0H2J11ykDcsVxZFZLNB1dc0o
	 ilPCyqsEPNSYYGrH6ImENXlVWz9jOoGbr65BZnrYxMnsHnc+dbW0y+WWILM2uDyWeKRr9
	 U4O7Kg5Se67WhD7LC5YrWisGNvobDoMGD/OFWlNC/tgiXRqT3zpmYztsA4BtJuWX0tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fDBHauma;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69839606A31F
	for <linux-s390@vger.kernel.org>; Sun,  6 Dec 2026 18:45:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fDBHauma
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1DC231F0093B;
	Sun,  6 Dec 2026 18:45:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796582732;
	bh=oE9sKdw+zeIH00hHxuLTfZPwgo9zIghZ1DRtF2yyHSg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fDBHaumaELkuXSpuMYzIYetn89kU/9eT8ubem+xnFmKfiGSINXZZJ466UAmFda9Lf
	 NL5NyyO8vd6rhftLHBRQm4NiSHaZv+YcuMvDZ7nnU4QUYDS2K/FBUhZmrmLn6Aw9pn
	 9eUnw4iiYp/Xk43LF5s8RDEOW75zi2kZDbv7b3yrBlQWA2HEunmigQb4D9zHN83Qjp
	 Iu+AoNjL+tyWz+XATiWPF0Y3VAvWA+9i+smxCyn0R6zAGAgUTMkBjpRHYIAdMdHNyb
	 vheUofwK2xE4PSM8/lR5gi4TcW+2/C6C13BPBt/5Mu7m3jgJMfkeecI73uyg+pXTMn
	 XMNikUEirC3Cg==
Message-ID: <sashiko-outbox-252720@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 01/20] s390/module: Skip ftrace trampolines
 allocation for empty section
Reply-To: sashiko-reviews@lists.linux.dev
To: "Heiko Carstens" <hca@linux.ibm.com>
Cc: linux-s390@vger.kernel.org, "Vasily Gorbik" <gor@linux.ibm.com>, "Alexander
 Gordeev" <agordeev@linux.ibm.com>, "Christian Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261206182850.1758673-2-hca@linux.ibm.com>
References: <20261206182850.1758673-1-hca@linux.ibm.com>
 <20261206182850.1758673-2-hca@linux.ibm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 18:45:31 +0000
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] s390/module: missing Fixes trailer for commit de5012b41e5c
--

commit 1e078b6d85303aa74dbc56aae9a446a8d0a85fe9
Author: Heiko Carstens <hca@linux.ibm.com>

> s390/module: Skip ftrace trampolines allocation for empty section
>
> If a module contains an empty __mcount_loc section,
> module_alloc_ftrace_hotpatch_trampolines() calculates tries to
> allocate zero pages via execmem_alloc(EXECMEM_FTRACE, 0).
>
> Since allocating zero bytes fails and returns NULL, module loading
> unnecessarily fails with -ENOMEM.
>
> Skip the allocation and return 0 if size is 0.
>
> Signed-off-by: Heiko Carstens <hca@linux.ibm.com>

[Severity: Low]
This fixes a bug introduced when ftrace hotpatch trampolines were added
to module loading.  Should this include:

  Fixes: de5012b41e5c ("s390/ftrace: implement hotpatching")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206182850.1758=
673-1-hca@linux.ibm.com?part=3D1
