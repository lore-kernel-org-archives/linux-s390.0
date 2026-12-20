Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797782780;
	b=S8dDufzsfDo6LNxSvea7ZE7LpYeSmfH0iRoNHG5RNXjGgprUzFCquOyyPAAtb52INT0h
	 cSF0PuKEhvonRYLtUQ/mKJbwPNVzEIlFe4BxCRpetCMI1okuGtilyzpXgFQjw1hG9lB75
	 hgd2KVN5cOGBnsFgPd9+5G3YTJTg8u3zH3QHq+mv/DCIiX8kLIc6zArJMhVXvRo4okJmq
	 8Yllw2vWG1Eg+k4DOQY7Qp96Pjn8xWzGt9ongtpxTNEKtkAtoinh2D7nJ1Cyuv+6+1vA0
	 duXOSjxJK7K+iDpSIvexUdgpQWDeAayX6SPM/nVNqBFiJg1RKGB2qwvUoLEvU9g3ERw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797782780;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=nPzvX/4SvvZwPu3FTS+qB0tOHxjPNMY76q90fmcBli8=;
	b=UCA9Fayx0AC/JYnmOEPQYFE5clRNsbf0LtNzQlcCYtwkxTyy9/LZNOqHha2ej4ewDiWH
	 WK2UqS36JkycMpIhnBFFzbTihA3BXXZkhoJwDXTJOYXa0YGSfczDqzhct5xPEvp0tgdbq
	 FhEcncLFu3HOUUFkSXSU+ygkIMl9HJDgoXh0N04Yg3rSY9k038CWptCSi8XKf0Yc9V91K
	 Pbs5u6qCqerP3FptWHeR3EQPGc5VxXpYpFEPGihlbUjV5QrTvSxed6I8td1wNSDBWDrf9
	 9ju4K9yI6KtywYhObIYIK/tAMI4xL1cXRm0p7GCs8ThLr8oEjFyNlq/R+oWz5FiBDmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=en8Wwtr3;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A17D9606A683
	for <linux-s390@vger.kernel.org>; Sun, 20 Dec 2026 16:06:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A17D9606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=en8Wwtr3
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so34205655e9.1
        for <linux-s390@vger.kernel.org>; Sun, 20 Dec 2026 08:06:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797782778; x=1798387578; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=nPzvX/4SvvZwPu3FTS+qB0tOHxjPNMY76q90fmcBli8=;
        b=en8Wwtr3hJGFsj5RIoWTwy1ALOac6LHgPrf1l1U5Swyasp3PmmYK5VhuwJzc0btsSy
         GBTMjC8Y23Iwlcymoin4TkEN+uG0yyqXDQMwn2dlxpyKFCOgqbLfccm0s9W60DcKWm8E
         ZB0HbrRAM/Uuw7hu7hlmeoZcZDoy7tWoR1p6Y=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797782778; x=1798387578;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nPzvX/4SvvZwPu3FTS+qB0tOHxjPNMY76q90fmcBli8=;
        b=0r5f6HMXWRXzwrfxHH7viHDWGVvzqpB9YIyYQzVz6S4ycnUV+qZ6Rs5vjGfCqPGA6t
         gW7Hel8oomEaWbpyFD+haq+Da1kf35JyWP1xX+X5vJgNWZ3nuZYjd0zar72PjNAQ44fR
         qLZgHFBPNPuLBikMZG4W5QczBOBPirO9wrr15K0hs5OkRMJc2YTfi/HL36pYvUHwZqy0
         loCbRKwm/7/nId3ADlPbDn3yxJw7KYLOnj8f+1AmmbnMssBb2NiG8jIH3wumbmNEaQ1O
         TPjH2/JBxUFC/HcI9eKzsFpJBhQvxcY3bHh0xMQOfM7JinAj4vrdi6EjeA7eCq8IJOm7
         C+ug==
X-Forwarded-Encrypted: i=1; AL+hErFgdsKxEiJcLQ3LfXIUqC1UBIm16qCIdjQLXq/IRx7ukAK/PLBTy7/RW/UekjE9vFpe0onp5njmJM5K@vger.kernel.org
X-Gm-Message-State: AB4q+uFJ6UVc4Q6T4wgDO2v0FtUvDPEw4xYJiJABsbRpFzGbMfyirgAa
	p5fIVf3JxN4muqh9kF8XSzViPp8Pwpv+Ask2Qqe1KkImb44kTxtGZvNLNlIdNxB4Tck=
X-Gm-Gg: AZFdTZfVT8qbgT1d6d0Kb56PZAfhjoOqcyHhKK9zIl/r0Mn+xZ8Y5U6c6VLYqal3bBs
	6ZaKDbK5h3EKFXJszb7PEqKr7y0luSrg9lqbRickt9/r4obxEaxlPUAdWYNH9fdWw5yynzkC1Yj
	5hxIQ/cZpqvLge2lDg0Yi330jZz3xHe+KLKgyoh0qXhbch7hADY5796qKTG61f2FS/JuyWWUPJD
	4t//ATHyCzwBy4xXr8zsgB2730FY/6KVof52ueQNU3QvEyV5Et1vy0qYO80DSWxh6P9De6FuYTT
	SAkv3aPJ5WZFfiEI3UEhQGNfv8cDRQ0UvlfV8e1q4oG8Lu1uLdMO8Ux0h7mntlxKEjIiqkgvdMd
	ums8AkiHGMQQu5v+K0lVnKhVJudn9h3Yb2MTf+piyT7XCRAOeClGRGE5qObqcQ79Q9N7nbzJjKz
	hXJU1HSY9kY24IVRmVGH7d4OoSyRqzbJOZpbX0vj6f63wU+6Fbuf7mPjzwvHevwAJVujtEKfEkV
	QztkkXWimTD0bTCVMSiOisHOHoZR+KIhqjQ9AkwJgrQ+eqKV/LxbyOXPu1Pb4XYsst6WkPvqB6X
	02XdoQ2FUG1AFXFkK5T466bBOlkhga8660nOP/sWL58pmJw9WF36LsORqy0LhD/or+pNry1PxWY
	1OHuEdF3yHiH11IbhwfXvcjjLcmtqfB7zHEsJQ7QF5eAFUckdf4tIPYpwdcSZoV/MGk2qP+mwCD
	khpoI2j1PUDz9KMYyD8VX0QU+ltguphaDJYlKhoJ/uHmWc6+zhVp5Ebjrxu9Pln2WjZ/Ad9p3uY
	fmbJhexrraP/jARXRaGQ/Qaje6VU0MY3y7a36jON5EDX3HL3E72UGPEmZJH9DKR
X-Received: by 2002:a05:600c:3b95:b0:4bc:155d:bf55 with SMTP id 5b1f17b1804b1-4bdb28d2bd5mr74693415e9.26.1797782777845;
        Sun, 20 Dec 2026 08:06:17 -0800 (PST)
Received: from chrisdown.name (82-69-42-66.dsl.in-addr.zen.co.uk. [82.69.42.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1419f78sm11317806f8f.31.2026.12.20.08.06.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 08:06:17 -0800 (PST)
Date: Sun, 20 Dec 2026 08:06:14 -0800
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
Subject: Re: [PATCH v4 1/4] uprobes/x86: Don't warn if the new trampoline
 can't be unmapped
Message-ID: <ayf89obmuvTrW33B@chrisdown.name>
References: <cover.1796862702.git.chris@chrisdown.name>
 <f6373a87b56071441bcae1febb9649f9a96c5da0.1796862702.git.chris@chrisdown.name>
 <axrwVvcMM0ROzTFG@gremlin>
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
In-Reply-To: <axrwVvcMM0ROzTFG@gremlin>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Hi Lorenzo,

Thanks for the review!

Lorenzo Stoakes (ARM) writes:
>Really? The commit that established the WARN_ON_ONCE() is commit 07c308eb2bcf
>("uprobes/x86: Do not leak trampoline vma mapping on optimization failure")
>whose whole raison d'etre was to eliminate a leak.

Hmm, what I meant was that the next probe in reach would pick it up again,
but yes, I agree with you that it's not ideal.

>This feels like a lazy fix - honestly I think the series must actually establish
>the invariant that mseal sysmaps was supposed to have, i.e. figure out a way not
>to unmap if you really want something sealed, or if it's sensible to unmap, then
>don't seal.

That's fair. Unmapping it is the sensible thing to do there, so for v5 I'll
leave the trampoline unsealed. It isn't sealed today anyway, so.

That does mean __install_special_mapping() needs a way to skip a mapping,
so I guess I'll add something like a no_seal flag in struct
vm_special_mapping.

(Oleg, Jiri, thanks for the acks, and sorry for the back and forth on
this one.)

Chris
