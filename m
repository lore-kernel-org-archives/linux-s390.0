Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796982041;
	b=xTpZG6ovLKhjHCwU0s7pJxqzGkb3FlItT6hvJ7LQSXXlf85k7ZwBteufeTzttdGTCp1v
	 os3sIDERnchN+qgSOTJeOFAqUEthPnHeB8u8h/JXDmKur5eHCF/rcASPUrvK0is4XPdjw
	 ZS7zQhPZ6oYGImkM4tE3wfqx5Prl9KWRb6Dmg4jBW+8HwggLNVwBmQ4hMJIBg4KjjGfWU
	 /bJlMcN7HptA65ITDYBOqpzt1rkrPtt+4BcYWz1JAEbNjMpe9D6le7c2c2/R9fsQRt36H
	 COihLY4BPeGb3FP63j895MjoqxHZDpQ8b7GoojYe7oM3P+zhpU3y2M6t5t15By8FiVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796982041;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Ox0TB+M3U94OGXVkeGi1K0HxSz5h+728Wz/jdeHP/Ig=;
	b=ePfqLrGKwcbCfANuKebmM41sVSWZnuptXTxS8cjGR/ArtpqAlARMqm7asflL6/ou+Jv4
	 X6hGlOKV9znbmEgn7fvVBJrlzR4B6ytiJIqKxPIfONfsUic/sZjD/78rHw7GS/2RkUQ+J
	 f2nP8VoOqag8Tlf++8crYfOlcSfhD+yq/hKeUKx3EjVQdz6RmBQRAORvEdpA2sgESWoPs
	 94fJ2bLFg6KqixZCJ8oMSqUIodl0zniTzbpA0u9Yin0wAKaDmtZ2F2X9/mVKl+Bm+cB/b
	 jKa4YshpKQfQK6H6rq3z8Bn9eL3FLHieWji7qNyr7TideuAGcw6wvgPvRzuYQm+CqSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FHHrTAgg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81D4D606A33B;
	Fri, 11 Dec 2026 09:40:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FHHrTAgg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C2E621F0093B;
	Fri, 11 Dec 2026 09:40:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796982041;
	bh=Ox0TB+M3U94OGXVkeGi1K0HxSz5h+728Wz/jdeHP/Ig=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=FHHrTAgg3jsWyirf3ufMI3dodKEXBOjrYutAP+/pTTE36DpnTn0pmGXjhIFmR+Cnv
	 aKTUZqe7Ct3EWuTyDuDNmXYwIkggbYFoY/cBPqxnuUzjl5IPBGxhYDugcCO5h3HUBt
	 NlAX5g2Sg+Tzl27W1abMQuBKiTtYn96OhVEGNIGO+FrhE4DxOEc6I9QqZpvUBT0zme
	 Z8kk7MdzcTtjHJSUnfchyph3n6/b9ru8SXT+6S28lRJJw/mG2/1Ay7CR1zEJRm52a8
	 1U5HgWz0yeTojQ98rCKFXpvErm7DZ86Rgoc07g35aIm50fvv5wIxKpm64t42TEbKrK
	 azIN7Ia0mazuQ==
Date: Fri, 11 Dec 2026 09:40:23 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Borislav Petkov <bp@alien8.de>
Cc: "David Hildenbrand (Arm)" <david@kernel.org>, 
	Chris Down <chris@chrisdown.name>, Steven Rostedt <rostedt@goodmis.org>, 
	Andrew Morton <akpm@linux-foundation.org>, "Liam R. Howlett" <liam@infradead.org>, 
	Jeff Xu <jeffxu@google.com>, Vlastimil Babka <vbabka@kernel.org>, 
	Jann Horn <jannh@google.com>, Pedro Falcato <pfalcato@suse.de>, 
	Mike Rapoport <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>, 
	Michal Hocko <mhocko@suse.com>, Kees Cook <kees@kernel.org>, Andrey Vagin <avagin@gmail.com>, 
	Alexander Mikhalitsyn <alexander@mihalicyn.com>, Shuah Khan <shuah@kernel.org>, Oleg Nesterov <oleg@redhat.com>, 
	Masami Hiramatsu <mhiramat@kernel.org>, Peter Zijlstra <peterz@infradead.org>, 
	Jiri Olsa <jolsa@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
	Ingo Molnar <mingo@redhat.com>, Dave Hansen <dave.hansen@linux.intel.com>, 
	"H. Peter Anvin" <hpa@zytor.com>, Andy Lutomirski <luto@kernel.org>, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Huacai Chen <chenhuacai@kernel.org>, 
	WANG Xuerui <kernel@xen0n.name>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, Heiko Carstens <hca@linux.ibm.com>, 
	Vasily Gorbik <gor@linux.ibm.com>, Alexander Gordeev <agordeev@linux.ibm.com>, 
	Christian Borntraeger <borntraeger@linux.ibm.com>, Sven Schnelle <svens@linux.ibm.com>, 
	Vincenzo Frascino <vincenzo.frascino@arm.com>, Paul Moore <paul@paul-moore.com>, 
	James Morris <jmorris@namei.org>, "Serge E. Hallyn" <serge@hallyn.com>, 
	Jonathan Corbet <corbet@lwn.net>, Randy Dunlap <rdunlap@infradead.org>, linux-mm@kvack.org, 
	linux-hardening@vger.kernel.org, linux-kselftest@vger.kernel.org, linux-doc@vger.kernel.org, 
	linux-security-module@vger.kernel.org, linux-trace-kernel@vger.kernel.org, x86@kernel.org, 
	linux-arm-kernel@lists.infradead.org, loongarch@lists.linux.dev, linux-riscv@lists.infradead.org, 
	linux-s390@vger.kernel.org, linux-kernel@vger.kernel.org, kernel-team@meta.com, 
	sashiko-bot@kernel.org, Jiri Olsa <olsajiri@gmail.com>
Subject: Re: [PATCH v4 0/4] mseal sysmap: Choose system mapping sealing at
 boot
Message-ID: <axu-35HvSjG3AN4u@gremlin>
References: <cover.1796862702.git.chris@chrisdown.name>
 <20261210004620.GDaxn2XBext3fuAx1Q@fat_crate.local>
 <20261209203133.6942f991@robin>
 <axoVBuk0ugHqkcgv@chrisdown.name>
 <20261210030614.GHaxoXJoH2ETOekCxf@fat_crate.local>
 <a54444b6-e156-4ff4-947e-3eadd78dffe6@kernel.org>
 <axqUSAgGO8BFUKu3@gremlin>
 <20261210180105.GAaxro4WjJ4CpZ7U30@fat_crate.local>
 <axrr8RUUPC7VEBL6@gremlin>
 <20261210201028.GBaxsHNNvTzeM9EWoP@fat_crate.local>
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
In-Reply-To: <20261210201028.GBaxsHNNvTzeM9EWoP@fat_crate.local>

On Thu, Dec 10, 2026 at 12:10:28PM -0800, Borislav Petkov wrote:
> On Thu, Dec 10, 2026 at 06:15:55PM +0000, Lorenzo Stoakes (ARM) wrote:
> > I agree with you wholeheartedly, as somebody who does
> > disproportionately-more-review-than-most in mm, and who has been burned badly by
> > the AI slop wave, I'd like to see more of a balance.
>
> Agreed 100%.
>
> > But sloppers in general are not going to do that. They're not going to do
> > anything you want. They just need to be ignored, long-term, it's the only
> > solution.
>
> Yap, doing it already. IDGF if someone is pinging. People need to understand
> that this cannot work this way.
>
> > 'Write-only' developers need to step up though, especially now.
>
> Absolutely.
>
> > I already dropped my reviewerships because I simply don't have the bandwidth for
> > this any more,
>
> Yes, otherwise burnout. And no money or fame in the world is worth a burnout.

Yup :) I have stepped over this line too many times... not worth it :)

>
> > I know many people who've stepped back from review who used to it
> > more, it's really a time that people need to step up.
> >
> > The silently relying on the 'usual suspects' to do the work thanklessly is just
> > not working any more.
>
> The networking people are doing something like a scoring system: whoever does
> review, gets her patches reviewed first. I really like that approach. I am
> trying it in a poorman's way, on a piece of paper.

Yeah it's definitely interesting, but I fear such a system could be gamed or
somehow create perverse outcomes/discourage fixes/etc.

But broadly the idea of a balance obviously is something I agree with!

--
Cheers, Lorenzo
