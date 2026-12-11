Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=65.109.113.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796962689;
	b=G3sxwrxFBFK7C61w8DC2VYTPhNKrKfXVp4Y9SzKgFxLFlzE+xb5U/NT6VhUVj+1+YzfC
	 5mZeHPtXpw/FZZIw9kurMJDi00n9r3eeqt6Nt3uNTvrr6WFWh4beULQ1+BVaFCYCKrxrM
	 tlyMOx+h87VCkAM6LpBiQBzsoxCS+QHtfAFDAcwf2N8LMI4gkNtA5JDkvPuhLx7RnUY9S
	 OCBhncYPdk25zFbmBD+htyaRrAfu7w6JPAOTMLSXWcyPF74iZ29+/8/IJxVJBVpeMm383
	 izVoLqnMuMzAObKvAjS+77SssOwD58Azo6hH0KJJedADx/iyDNAhvKNLgjx3pYIxWWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796962689;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=duIPwc5EpkkHpss7Cwzm0fEH3lKsD7Gp31weqOw3X7Q=;
	b=XcDLLrjieD5In/X9Th+C6elrrQtacReul31Z6Wfh9P3j804TxzmggwTBROHNUg+2WZn7
	 wx7YkDUO6HqmJJMo75PcaMiPieYpiphGIycCMf8BpE+6fbpY+SMKTCqBbVJnkfBGSOM6O
	 Cd1Z8NJ1k0DrASCPMeHkCaR/E4EW5JpL4O4YCuN/MKHSauU/7c8zOIKAFPiGOUwdmKRnQ
	 vgMXEIxOq6bQQptGZ0XBXShglwxsgPwOtctoex5xQB/C5TmefpMGPshPu2RaFWq5ULmWA
	 IMSzXaQowvjHA1/04iLl0/hp+aDpMzLL3oL0QS6O7jxZbp29niVThLWTkhwPOQgsluA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=alien8.de;
	spf=pass smtp.mailfrom=alien8.de;
	dkim=pass header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=amiNVFrc;
	arc=none smtp.remote-ip=65.109.113.108
Received: from mail.alien8.de (mail.alien8.de [65.109.113.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F918606A31A;
	Fri, 11 Dec 2026 04:18:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F918606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=alien8.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alien8.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=amiNVFrc
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id 8620340E00B8;
	Fri, 11 Dec 2026 04:18:06 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10026)
	with ESMTP id sRQZXi7qWja9; Fri, 11 Dec 2026 04:18:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alien8.de; s=alien8;
	t=1796962684; bh=duIPwc5EpkkHpss7Cwzm0fEH3lKsD7Gp31weqOw3X7Q=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=amiNVFrcU4vOHNyuKyHDf7CJ4ZlLNYrhSQ56nVdn1JBdIqqNrkMUe2HqfnAGhPtL8
	 OGRq0DEOtmpKPnH5MSnwS2jtbkNxNGKwynuqIw/Bi+gQ0H161yZcUeiHKQwzkytKrU
	 EPS5LAhLglN+2fKhgIu24OdsGE7ezdgLZDYZ02jkXVw0AVCrEHTFN2IbdKjzcAkUga
	 W8kF2TBAQxo5U4WrnQS3AR42+xJV8dl+q/TTj/RUVGIaBUq7zzm5NOQjamuaJKPgCP
	 jcgqBdiS8eCxRbjq58uSLVLK16Ckcb40wW/2jUXn/lZFDhiGOYM6jOPyCcYlle+MwX
	 4hlShW4LTdS9IHWIZpqF7OMzHkE20JFdtZd3A7goI+xiiA20A6Zhdjtrkk4p5ru1gg
	 1qqmbBdLVbJhh0Xzfyke0PZXk+MgIc+U7hPB4QMwxL1o9sLcKMfrQVIMfw985gUL6l
	 FKS7h9HJ95g1JIrCTkrlRm+U+vv3qSKpWJUabquVS+09F03G55beR34FIBgZPnQ30b
	 BOPynvoBcUZVCh0cqnmTTDeo/mOqUaq9qsyt3IJsursbOi/mw50lPkwDYooXrk001v
	 B3lfyC6upxfeE7Sn125EmAkG7rhhKR2u6+WK8iebbuO9RssDxLk4HnJyUuHTSYJB9D
	 cisZDjkqn/4y2YRpsyWzWgSA=
Received: from stx.tnic (unknown [IPv6:2600:1700:38ca:c00::2b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTPSA id 5BDF640E0219;
	Fri, 11 Dec 2026 04:17:02 +0000 (UTC)
Date: Thu, 10 Dec 2026 20:16:59 -0800
From: Borislav Petkov <bp@alien8.de>
To: Steven Rostedt <rostedt@goodmis.org>
Cc: Chris Down <chris@chrisdown.name>,
	Andrew Morton <akpm@linux-foundation.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Lorenzo Stoakes <ljs@kernel.org>, Jeff Xu <jeffxu@google.com>,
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
Message-ID: <20261211041659.GIaxt5O1ddU36UjoUz@fat_crate.local>
References: <cover.1796862702.git.chris@chrisdown.name>
 <20261210004620.GDaxn2XBext3fuAx1Q@fat_crate.local>
 <20261209203133.6942f991@robin>
 <20261210015921.GGaxoHed-JVVbEFUVN@fat_crate.local>
 <20261210092313.78d1a4a0@gandalf.local.home>
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261210092313.78d1a4a0@gandalf.local.home>

On Thu, Dec 10, 2026 at 09:23:13AM -0500, Steven Rostedt wrote:
> Yep. But it does help in the review workload for me. When I see sashiko
> responses to new patches, I'll read them before reading the patch to make
> sure that sashiko's reviews are not bogus, and let the author know if they
> are. But if sashiko's reviews are fine, I just wait for another version
> before even looking at the patches. I'll read the change log to see if the
> work is useful or not, so the author doesn't do too much work fixing
> sashiko issues when I'll nak it anyway ;-)

Yap, same here. I do like Sashiko's reviews, even if they're wrong. Because
people need to explain why they're wrong. Either way, it asks good questions
which hopefully makes the author reflect on their code.

We have an internal Sashiko instance which lets people talk to it and do
a back'n'forth with it until the patches are ready for human review. I'd like
to have that for LKML too so that we don't need to pay attention to early
submissions, where the silly stuff still needs cleaning up.

> Agreed, but I've been of the mind set that the human looks at the code
> *after* AI has finished the review. A human should look at the AI comments
> to make sure they are not bogus, but when the AI has comments, that patch
> falls to the bottom of my priority list until those comments are addressed.

Agreed. That's what I try to do too. I ask people to address the comments by
either working them in if they agree or saying why they don't agree. And if
you do that, you've pretty much taken care of review feedback.

> Agreed. But I have stopped having to tell people to fix the stupid things,
> which AI has been good at telling them about. But at the end, it is a human
> that makes the final decision.

Yap.

> One thing I've started noticing is the AI code tends to be harder to
> maintain. One specific thing it loves to do is to duplicate code all over
> the place.

Yah, that's the taste aspect lacking, I think.

> I guess it could be taught not to do that, but for AI, duplicate code is not
> an issue. But for us humans, if we make a change, we need to know where
> those duplicates are. Having helper functions is much better.

It probably will learn over time. And if you have your own AI session where
you keep telling it what exactly needs to do, it'll learn some design
approaches over time when you keep asking it to do it this way or that way.

> That is just one example. I'm sure there's more where AI's code generation
> is great for the current environment, but it may not be best for adapting
> for later changes (unless a human tells it to).

Yeah, same experience here.

That's why I always say "pfff" to all those "coding is solved" chest-beaters.
You do you if you think that, I will check everything AI does.

In any case, AI does help in some cases but in others, it actually adds to the
workload. And I certainly can't stomach all those submitters sending AI
patches with a wall of bullsh*t text commit message which, after wading
through, is fixing some stupid error handling corner case.

Yeah, no.

-- 
Regards/Gruss,
    Boris.

https://people.kernel.org/tglx/notes-about-netiquette
