Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796871435;
	b=B0abqc/qwk+ppb9HMP8yMfEK74fmRPDb8MZZXmHJvyVTIKeOlCHNOwAjX4NLC9UAH/RU
	 GRCWYur9E+6BXctYDznh2mxH2HGZ8NpnycsvqmlEYGyYQ/jkqz6xhf9vfySKhSgyZMi8H
	 J4Z0dzTbqXv7XiR5qvPpcX6gkLfex0AImSvaOsTqyGZup2ZCjZGCwZndrBw+r2OyosPjx
	 ArM6EOdgsjbDzfM5KuUx7rEALSfVTtEbH6v8eH0hCUnuuN6vOxlt30UM0gzwo28uiDm1H
	 Awn55HRlUcESZlPCJ7rAlZ8tAemAww5+m3x2iP8BdfwxF79GESFoT3WU7W+AYzfb90g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796871435;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=+l4Z1a2nTKcXydRryj4ZAE45+jEK0v37YZN4LS1m8n0=;
	b=zwh1QbJ3Q6hJbzchAujVZpSYOhCFjmhSRYgzumj7Q608i2PE4cg0OhUhy6R/JZHCv75Y
	 ZOk1qpJdnPegU1nIbf/Sx1E5a8mhzdGzP1QG/6MnlQ0ziL5rcEy+45cfwygmE6bxJsRma
	 2dznkYggNOtWEpzzxuHXYA5vNTxx4OJ5SxX3U65H8xDzo7R55ddcuyFqsXLU0U9cvZ5d8
	 YAkxiWTDmKhOIiSCg8hnSJv48Vp4ga9YYxGZyMCmqAbMHfta2oRwxJadU4AdNddnKDNhU
	 SrDpoVqNjXsWbQ77qNAPVt2DJof53GW4tHy3EbofPtNXuO86mVCkW2WilO/VKE3w+RQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=gGhz7cH7;
	arc=none smtp.remote-ip=209.85.128.169
Received: from mail-yw1-f169.google.com (mail-yw1-f169.google.com [209.85.128.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D28D606A32F
	for <linux-s390@vger.kernel.org>; Thu, 10 Dec 2026 02:57:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D28D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=gGhz7cH7
Received: by mail-yw1-f169.google.com with SMTP id 00721157ae682-8b4cd576f2aso11802857b3.0
        for <linux-s390@vger.kernel.org>; Wed, 09 Dec 2026 18:57:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796871434; x=1797476234; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+l4Z1a2nTKcXydRryj4ZAE45+jEK0v37YZN4LS1m8n0=;
        b=gGhz7cH74RGO9IIu9qT9DDLYInq1Lz9ISFkDhPHzz91YfPRISX4ctsThrv62lK5xvx
         Itee9jgZuEYBaz6jtXVoPByo7AAq8hOdD/Kdp4ckZrwJhQ1wZ/kPII5ByoWmjgAkNgf9
         EktEFe6bPji/S1dfScPF03VwW3AokACugLf/0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796871434; x=1797476234;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+l4Z1a2nTKcXydRryj4ZAE45+jEK0v37YZN4LS1m8n0=;
        b=mAsSJ9zuR3WlpHoanMDADzvNAQ9btNMNswxNkYexBRsH6hXsb+Wtf6vZmu8GCH1BkL
         eBHfLKtnQ9dmE/Y+8LKQ958HW1By0/6Z3hZNxzmaWd7Vq2DQgWWuLu1aGMfa6dDMHgt9
         8HazEx6W8/dXDp/vnPN4Oy4G/bfpZdMUOPlmi657Cgw+sMAdo4NbH+RFR58fRu0SnVEe
         xiC3qioX5v2TyF2IqEFb7d7AL8e4tzZzNryd9NA/LPGpvZirbdbqy6Ky7m85V/E5SUSY
         +cXtjjjpcMTRxj7rbOPrzOGK4YlrJ8p7FpyxQwU+zgXbtaQ775MflcZEP0T82LMwyFmg
         87XQ==
X-Forwarded-Encrypted: i=1; AL+hErFWcG9s6VsDiT5XIkr/yvqpUeq57jNVzrAC+5fUxu571lCJf4yE9VpfweVZIiW82Wf5IJoklPZBFSAW@vger.kernel.org
X-Gm-Message-State: APuU4Z+NY4sNdssWlpnES3QIyfvQjwme6hYP+EuYLvQGscXmms4psFmg
	fUjh5oVHnvTtKfBKrzzQ/XC8dkM6hIlZbnEGC+uc0ucegub8d9PAmvCvqB4NYM3FP4c=
X-Gm-Gg: AZFdTZel56tw+peGXrdmYMHFfVmeql4TtV1VOoBKbdZslK6I6f3Fv2+PBXTPwA6n/YX
	KJhFVytnTmfzIWaN20OLvfwmRk9j+HpNTboryiEtdqRGMKMjOG3kKiNJ8W4Zl8KAwCXl+PlsFZr
	VqBS9uqfYc7vfCjrb1RpqSNfBcZNmrpv2tpKjXReJF1oFiBYENh9WGe93PdiwmzBaoMg72k/ehp
	iYQIXMtYYYS+R9zd9Ayv26Xjv0BHoo7vc674q0QN7hWvBtTdRXWE0HSD9APzC51wWpwjLvDgFf6
	ys0z9HJyIn3JRejAk7nfP/Q2n3IUIVGq+vBDkZEsk0lNFdWkG5hRhA6ERpmKAOVblioZj/cHylG
	inQZx3CMwkCydk4U59DMNc8cP3H0lhpW9U9G0qjuZsB/WrNToRt9Vgm0h5NdZgkzMFI+rIUITlt
	8Tx9+SJ2xQQEJAY3ZBgBaPNZWoqPPPTdSOx3rB6zTLKibVBQ4/x650wAEl2ShkDaaZA2pGk87l7
	TCGsRsVZmMoYf67JiEFAZJbKsay19t0OOGcDpwLiYz6XVsvTBxcUcqvE3PvErsJlEfCzQnvEUuj
	GLUQW2ZiPalYhgVs4EPyDjqjSwOxkKdBnsAWhHPiJr4jKpMji3+2vFFLDiGXHkEBxLr77CbLMUk
	5Mw72o0HFfRYUfiN6aHwUvkraVHl1kNcyRCpoKVaDWA84rtJtB1MP9u4LbKcQ/vKqrkbj65WFgu
	tgSedV7Rqf0hcs7B5V/bGkyVsyiXhvl7H0sWMUS0K2BGeKCCw2O1Qnjdaw13kjYArPG8aGsKWmG
	vp4Ahi7dHlMI8Y8XmmV
X-Received: by 2002:a05:690c:ec7:b0:8b4:cc2c:9094 with SMTP id 00721157ae682-8b735a4623bmr27603167b3.19.1796871434104;
        Wed, 09 Dec 2026 18:57:14 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b73668b017sm18876757b3.21.2026.12.09.18.57.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 18:57:12 -0800 (PST)
Date: Wed, 09 Dec 2026 21:57:10 -0500
From: Chris Down <chris@chrisdown.name>
To: Steven Rostedt <rostedt@goodmis.org>
Cc: Borislav Petkov <bp@alien8.de>, Andrew Morton <akpm@linux-foundation.org>,
 "Liam R. Howlett" <liam@infradead.org>, Lorenzo Stoakes <ljs@kernel.org>,
 Jeff Xu <jeffxu@google.com>, David Hildenbrand <david@kernel.org>,
 Vlastimil Babka <vbabka@kernel.org>, Jann Horn <jannh@google.com>,
 Pedro Falcato <pfalcato@suse.de>, Mike Rapoport <rppt@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 Kees Cook <kees@kernel.org>, Andrey Vagin <avagin@gmail.com>,
 Alexander Mikhalitsyn <alexander@mihalicyn.com>,
 Shuah Khan <shuah@kernel.org>, Oleg Nesterov <oleg@redhat.com>,
 Masami Hiramatsu <mhiramat@kernel.org>,
 Peter Zijlstra <peterz@infradead.org>, Jiri Olsa <jolsa@kernel.org>,
 Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
 Dave Hansen <dave.hansen@linux.intel.com>, "H. Peter Anvin" <hpa@zytor.com>,
 Andy Lutomirski <luto@kernel.org>, Catalin Marinas <catalin.marinas@arm.com>,
 Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
 Huacai Chen <chenhuacai@kernel.org>, WANG Xuerui <kernel@xen0n.name>,
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
 Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
 Alexander Gordeev <agordeev@linux.ibm.com>,
 Christian Borntraeger <borntraeger@linux.ibm.com>,
 Sven Schnelle <svens@linux.ibm.com>,
 Vincenzo Frascino <vincenzo.frascino@arm.com>,
 Paul Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>,
 "Serge E. Hallyn" <serge@hallyn.com>, Jonathan Corbet <corbet@lwn.net>,
 Randy Dunlap <rdunlap@infradead.org>, linux-mm@kvack.org,
 linux-hardening@vger.kernel.org, linux-kselftest@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-security-module@vger.kernel.org,
 linux-trace-kernel@vger.kernel.org, x86@kernel.org,
 linux-arm-kernel@lists.infradead.org, loongarch@lists.linux.dev,
 linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org,
 linux-kernel@vger.kernel.org, kernel-team@meta.com, sashiko-bot@kernel.org,
 Jiri Olsa <olsajiri@gmail.com>
Subject: Re: [PATCH v4 0/4] mseal sysmap: Choose system mapping sealing at
 boot
In-Reply-To: <20261209203133.6942f991@robin>
References: <cover.1796862702.git.chris@chrisdown.name>
 <20261210004620.GDaxn2XBext3fuAx1Q@fat_crate.local>
 <20261209203133.6942f991@robin>
Message-ID: <axoVBuk0ugHqkcgv@chrisdown.name>
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

Steven Rostedt writes:
>Sashiko review! After it comes in, you just submit the next series to
>get the next update from Sashiko. :-p

Please don't give me ideas, I've only just promised Boris a week of good
behaviour!

Anyway I think I've found my first kata, and it mostly involves sitting on
my hands for a week and staying away from the send button :-P
