Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797242604;
	b=yYsDyNQGpjXwKEVqjaM//sQ5pDvzVsOVc5fcdNHQKBImTGtx1D18KWoMd1kdwJpePiT9
	 eLiMVU6xdfJRKmuWH61/zQD17HafyiY1t5ldiUsPCckGzjpEI0+22tay6zIfmiV/yq2cA
	 QLHpNGqMehwidQj+lIR4aiQVHF38K7CCdUuXfwahXKZvbCbcq62X1wcXEJewmNQUsIGwZ
	 jCxDxG2ikLnE/Vvzu01KOvGvNrm5fLJTa62eR1inALtzhjIt9pBXO/VMTXfnJmygdwrgq
	 TBTCe89Q7gRr2C9SWJ2cNwCdcSB0DfdBpxNf3h9aEZiRu3JhlMp63kVvZXFT3yx+udg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797242604;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=mOFkMU2iZ0yZZyiLugjCTPzx9xyxeg3kIGJ1It0bGuw=;
	b=h5ypwZF0vJD4spyAbCjnephhwq1Yfapxv5sF480UTtZjPYNJY+v6O4sM2/PuAWsoaLbm
	 yYXWzDVIGLGa5Hc1zYbdC5NEgHBtQWConR2dvgdj07Lf4r4pmGhawFu8tVH0TZmIYPxL5
	 QSh5D/jPpCrnLk+jehmH19cjUJknNJvmewRxI3oXEMowHhyE5xWZsETCJ4ecA6Gj/k5z+
	 gh98CD//53iH0Cmd2XUhdEAQtkZ5U8mq0+TN0ZPQLMq11odImfUuW2wiDv5hZgFHph5Un
	 u2Ym3YEp3DEtyGym6TONVc2jEGYIvm/rtgzM6yirn8pa85VbhV1hbIpHGyQEFagTvpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NbtfANcs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAA7C606A31D;
	Mon, 14 Dec 2026 10:03:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NbtfANcs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 67D641F00936;
	Mon, 14 Dec 2026 10:03:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797242604;
	bh=mOFkMU2iZ0yZZyiLugjCTPzx9xyxeg3kIGJ1It0bGuw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=NbtfANcs23Fdh1zoZDm3DCLZp3BiPqe6B7v3KtndH0ykqJ+7DGWBS+2+pKc73FYMB
	 Rk1MPDoB1pFDAHIAtkBHa9dCZaxvqgup6t8BcH7vYSA7g4YEBxsO5O2ZXqJtQtByBp
	 VyI2+zAIzEB9nz1+CkBkS6au5eR0QK/9N+WF8hu5so/qSXTG3qdv+cFvmcyzAxNDff
	 TQhpGqkdR77ebCAprZGvFHzdma3NpeRmz/xynqmNHMwA0ce7iM13o9855qjIiRgIb+
	 X5iL8j3S9AaQskd0SPRZEeOyRS2Os0dsekdYDf2BqHZirDBzi9SAPiNz5Lv39sQcX9
	 9/YhU+8hBmzCg==
Date: Mon, 14 Dec 2026 10:03:08 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>
Cc: Borislav Petkov <bp@alien8.de>, Chris Down <chris@chrisdown.name>, 
	Andrew Morton <akpm@linux-foundation.org>, "Liam R. Howlett" <liam@infradead.org>, 
	Jeff Xu <jeffxu@google.com>, David Hildenbrand <david@kernel.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Jann Horn <jannh@google.com>, Pedro Falcato <pfalcato@suse.de>, 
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
Message-ID: <ax-7G6j0FSo5NoCF@gremlin>
References: <cover.1796862702.git.chris@chrisdown.name>
 <20261210004620.GDaxn2XBext3fuAx1Q@fat_crate.local>
 <20261209203133.6942f991@robin>
 <20261210015921.GGaxoHed-JVVbEFUVN@fat_crate.local>
 <20261210092313.78d1a4a0@gandalf.local.home>
 <axq_lF4hftlq50IK@gremlin>
 <20261211114524.5ce24fe2@gandalf.local.home>
 <axw2Y8yWLYpODdz-@gremlin>
 <20261211140704.755b7980@gandalf.local.home>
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
In-Reply-To: <20261211140704.755b7980@gandalf.local.home>

On Fri, Dec 11, 2026 at 02:07:04PM -0500, Steven Rostedt wrote:
> On Fri, 11 Dec 2026 18:19:26 +0000
> "Lorenzo Stoakes (ARM)" <ljs@kernel.org> wrote:
>
> > > Well, for me, the AI patches I get are mostly bug fixes, so Sashiko has
> > > been a very good reviewer on those. Because what happens is that the bug
> > > fix being sent to me can cause another bug, and Sashiko usually catches
> > > that.
> >
> > Yeah that might explain some of the difference in experience
> > here. Obviously get plenty of those too in mm, but also feature series as
> > well.
>
> mm is also a much bigger subsystem than tracing is so I can imagine you see
> a lot more crap than I do. I've been very lucky as it's basically 3 to 1

Yeah, I think people seem to target mm for some reason for a lot of this stuff
too :)

> signal to noise for me with the AI patches. The bugs they find are
> legitimate bugs. That's probably because there's a lot of rarely used
> tracing features that have a lot of bugs in them when used excessively.
> Specifically the histogram and synthetic events (which really need a full
> rewrite, and I may even use AI to do that! ;-)

Yup we're seeing 'certain' areas of mm we knew were iffy getting actually very
valid fixes, so alongside the slop there's some good being done there.

>
> I usually send Linus fixes in two or maybe three release candidates. Now I'm
> sending a list of fixes *every* rc release! That has never been the case
> before.
>
> It does make my workload higher, but I actually like the fact that bugs are
> being fixed. Even if they are for rarely used features. I'm working on making
> them more known and using them more.

One hopes the fix wave will calm down, time will tell...

But valid AI stuff != slop.

>
>
> > > Please take some time off and relax. You deserve it. It really sounds like
> > > this is taking a toll on you and I do care about how *you* feel.
> >
> > Thanks that's kind of you to say. Sorry if I sound irate here, I mean I am
> > irate, but at the schloppers more than anything/anybody else...
>
> Hey no problem, I fully understand your frustration.

Thanks :) Will buy you a pint at $NEXT_CONF :)

>
> BTW, completely off topic, but I did order your book and received the
> digital copy of it, but when am I supposed to get the hard copy?

Ah well yeah :) Let me say that I am as eager as anybody to get the hardback,
and sorry to everybody who pre-ordered and is still waiting.

So we're currently still in the edit (though making good progress), and hope to
get things sorted early next year.

Hopefully you should have access to the early access PDF which has the full
text, albeit unedited.

Thanks for buying the book :)

--
Cheers, Lorenzo
