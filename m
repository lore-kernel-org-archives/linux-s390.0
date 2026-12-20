Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797782777;
	b=cNBhcphkFcPauIu7EIlmOQ2I+DuCGrRNiPUYpJHfHbUEd/cZoRRifw8KITFyZU2//Lqk
	 nGg7jpIsPPMCRy6GQT7huHDh1UM9zVzF1LYtaOSskUWqagCW/eR1LS5RCFiSIzgpl5qk9
	 YYOBqJ6BIVn752jN7PxDGBLdzHABPDBs+Ggq87qH3nPZXlFjLt/2uMK4EnMe9qOfiyuGe
	 DU8BLusKX9KduBOeU6ifEq7Y+AgyHpmnfOCbRTcb8AF7GbBJgn+CdQlbR6JTYCXb+OBkD
	 U4/ZwrxaJKCirhPRsJqvP/eQqHHbHxtrXo5tX5BuQPzLIGneiVu3zvbrUNoMvb9GfSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797782777;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=PYjZMC/foKP+FBeM34ABs9aonOhtqNcc5LR3zr0/sVg=;
	b=LY+j+fK+Vf+SOhOYn11mxYjUkp4gg16FRHoxJy13/t3HIISutGUSkN+HtkeIdj6bqffs
	 bi0NlFWdlGgpTeWK21VGIZKmVIESo5wN0ugyUzDqA6dQmiyINqVZE2ZROXQHoQJquo00T
	 VfAVmJby/DWLUFSCfETjOSsDVOA4tmuV8pA8WWUPBpmULJowoEyCzxZozDwP9jP4Mz7fq
	 lvj9suAruQe5CgnCbg3s00kItVhcNUboUvelj4CfUB2Fe7hKh4PtQeBMxXyfmSYQXNaBT
	 4NWYYAqENJvWzBmetGfW2cJ4D1ftWz92ddYkhC7A2PTerQ/kSnAv4OhY7aJCqKzGr+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=GydHCw82;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F03E9606A333
	for <linux-s390@vger.kernel.org>; Sun, 20 Dec 2026 16:06:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F03E9606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=GydHCw82
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bc287e4799so35464395e9.3
        for <linux-s390@vger.kernel.org>; Sun, 20 Dec 2026 08:06:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797782775; x=1798387575; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=PYjZMC/foKP+FBeM34ABs9aonOhtqNcc5LR3zr0/sVg=;
        b=GydHCw82YDNi73P8CQ5Vg6M1vuqszKCD1iEVNTDPk1F+CJpTJ0XYq7a67qBTMeoHQH
         1e3AKNcG/TI2ucqTAUbOZFAdiiD0xRUzM58lByOJHvwwxq+FKIhTHHzJi7vFqgaRCx11
         rXOBehiayG1IknIMUVR9PZO+qadc9B+8jd7lE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797782775; x=1798387575;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PYjZMC/foKP+FBeM34ABs9aonOhtqNcc5LR3zr0/sVg=;
        b=r+zx694T/m8HeYddYbnJhO+dCH0EDJo0f390lRURFCNe8457QIo1Rxhc/85xkiLfiC
         nQx5SQ09Tsw6LSQM4FbgWxe4dEYirQPUgSpvCicnvkItLq1zXLtb9pRv65hQs2TVJ3cQ
         Yx24pMr6uPdKi2hAJ5KROACeUY0WWu7RaHNG1G04ajoi7RT5zUPIy+x1Ii9EY/gZ3ZCi
         rIV2rf6vs9F46KRs7G1nZEF+tl9/c1BE4K1JC32ZvUc76/Hf69BpVsJnQ+rJkdmz4aqx
         kbrUq6/8rH6d0QxB1sT1hZGWz5pVRyLCbvi1s1UZ9e9SxndCJsaS5XjV02ZF71WIyNi6
         GaZQ==
X-Forwarded-Encrypted: i=1; AL+hErG3EnCLE6FpP3oBskBeEAFJDmRf7fy/mb7ntMHzlgDYp8eNhA+3zGw/Jf2hOhGn6Ob8DiFy8k9lxNIH@vger.kernel.org
X-Gm-Message-State: AB4q+uEBYmPc3dn10wAa4H2izDBRuicZUyBgkPqkdZAPIAcX2JfSBcCt
	I2UwstuyTERMQrC+GzPOeAIhqp3qzgrS73+fWgW2DjYVJbV3Gb2E6OrNyVruVlBHKl0=
X-Gm-Gg: AZFdTZfPncN/vAXTmmV3hNdKpf4OmgPh+CATEzI12R8HwyLvArWQ8iHszna7TOOTW6X
	G2p1P9BqZFdre9h82z35ejN4RK0LWrncOYDlUZata/UStyk3y0CC2Q0smRIcuLHlWTKtTRzF4Bn
	iNa0MlwFh7XFneSFVa/SH7PeIlc/iWi+YduwboDS/LZFSs6JjjrKK8Aagbuf+/6piPU/XpQw3Lh
	DOVmeiT589WuYZM7bk5fWtcOfjiKG3jr+VOtaIg77xRU7GH3FoeUHJgICpqxJgHyviPKo4tg+gM
	N3mgaJeNSZPfH6xqy9rdzndw5QGCP+PCEYvbEMDKSrJo9MUuF0WizTQzaoWSa28VrKsBgvTsZca
	0qyhiE33glJ3jYUSMjpTO1rL9pzGf9+KWgA4JhXUAheteOtF1VeHJM9Wfcwum9BhLc5c4IH5hjr
	1pTvpL70MJ3z3l2wadEmGHHC+LHQDVbB4apUFV2LGb1C6GXrFB+BVjiuOrmSONgwqPSfZydHgVY
	+2X2qcEs+bPJaumkvI9r1iUAWUYOaQLwAJ3ncxjnL0D9RF9Te9jmVZP4O62MnZP+NP+Hr8aeFPs
	B9Jr9pfG2AiBwyTNGF9TCdJER0Xpwr1yc3Fk/I90hiAIuP02l3KJ/ylwom2IWrFAmh1pCr5oTDC
	cIyTMV2sxao/rzGY9cTZF4QZjEyIdmjgXgyKkAgdN1ku2Q/PAYUQKML00TYiBYnyrB9MO4hdtFB
	da3MaNafwp9rYZ6Hy6gMuHkNdSl3Ova4kPZt6ptLYE5WdJFXPBsEK5f/aLXDimstExxaKGKdlN4
	xOyj0NsVJjhB9z8ILd2+ceUjJduIKeK3thS7/1N9aQdH7MJtuuaa7mFvUSZUlEFiw==
X-Received: by 2002:a05:600c:4e91:b0:4bd:bf11:c3cf with SMTP id 5b1f17b1804b1-4bdbf11cab5mr28171825e9.16.1797782774562;
        Sun, 20 Dec 2026 08:06:14 -0800 (PST)
Received: from chrisdown.name (82-69-42-66.dsl.in-addr.zen.co.uk. [82.69.42.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb1056841sm117593885e9.13.2026.12.20.08.06.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 08:06:13 -0800 (PST)
Date: Sun, 20 Dec 2026 08:06:10 -0800
From: Chris Down <chris@chrisdown.name>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	"Liam R. Howlett" <liam@infradead.org>, Jeff Xu <jeffxu@google.com>,
	David Hildenbrand <david@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>, Jann Horn <jannh@google.com>,
	Pedro Falcato <pfalcato@suse.de>, Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>, Kees Cook <kees@kernel.org>,
	Andrey Vagin <avagin@gmail.com>,
	Alexander Mikhalitsyn <alexander@mihalicyn.com>,
	Shuah Khan <shuah@kernel.org>, Oleg Nesterov <oleg@redhat.com>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>, Jiri Olsa <jolsa@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H. Peter Anvin" <hpa@zytor.com>, Andy Lutomirski <luto@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
	Huacai Chen <chenhuacai@kernel.org>,
	WANG Xuerui <kernel@xen0n.name>, Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
	Heiko Carstens <hca@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Sven Schnelle <svens@linux.ibm.com>,
	Vincenzo Frascino <vincenzo.frascino@arm.com>,
	Paul Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Randy Dunlap <rdunlap@infradead.org>, linux-mm@kvack.org,
	linux-hardening@vger.kernel.org, linux-kselftest@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-security-module@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org, x86@kernel.org,
	linux-arm-kernel@lists.infradead.org, loongarch@lists.linux.dev,
	linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org,
	linux-kernel@vger.kernel.org, kernel-team@meta.com,
	sashiko-bot@kernel.org, Jiri Olsa <olsajiri@gmail.com>
Subject: Re: [PATCH v4 0/4] mseal sysmap: Choose system mapping sealing at
 boot
Message-ID: <ayf88sLKTwsm7NuD@chrisdown.name>
References: <cover.1796862702.git.chris@chrisdown.name>
 <axrTVeU4vOf4hM33@gremlin>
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
In-Reply-To: <axrTVeU4vOf4hM33@gremlin>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Hi Lorenzo,

Thanks for the review!

Lorenzo Stoakes (ARM) writes:
>Andrew? :) I don't see anything on-list about this, so presumably an off-list
>request.

Yes, that one was off-list, sorry for the confusion.

>Can we not just have that change be part of this series?

Sure, I'll put the move back in for v5.

Thanks!

Chris
