Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912622;
	b=Bx/TdvlYCdIYhjr+ksRm4dE+fUtpljSnyeuSy1k4FLoRMpyT96kiyW1/MdPSIij5Mk/2
	 Xytm421rrtANQwAA67mpwHvbj84v41k0VeDx2Ya8hDg57Tbu30t9EhVCgZIRtkpi0MaaJ
	 Onut7cMUdxh4D1UPBm16wLfBNVQ6rwhikvpgHkzyuGzwYkaH0C0/aN5g/cikEk+KKmVm9
	 22MDyopOz45s/+ujqzq5PuQVIYstpOSvgcESuICHHhV6ftRyxWIxCeGkjMmq0ZrvNjQPE
	 71aCJ+7vf4mpw+Y16VXCNhoRv3yVI1wavVlI7gfztTVfNQbJfSQKK6scIq0JzxkHVlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912622;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Rspamd-Server:X-Rspamd-Queue-Id:
	 X-Stat-Signature:X-Spam-Status:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=/fj/iu+jELi/xzuJ8E+37o7ArpZCwWGRvm9D0N4Deqk=;
	b=KRGn824wUTwgYHiEqJ3MsUoC2j9rAPAAf7P5Det1T/hBEebPxq7uiw4i8TNQz1K9nb76
	 BcsFcG35iep8eYmQ8Fqe5n5wxTAw/wZw0fgIG4OZRhL+M4u1HrtTxQa0pIHYirFBWbbfs
	 s8q4uFBa0KDhXniU0LRVCqEzGy9HWLl9Nq8SIm3o67S6P3K24SmhnqLJuDIxx2cpegdHf
	 JiPZLn6pIRrjmNmXRL27xAkpDw2V5Gp4sDkLfcAazm4iUQvOIbZO/XnatRFxIuIV/58s6
	 Sjh+mWR3Vb3m4sPSnBmhDJ0Ur+0ISndsW1GUVGq8/BgqEarDFNBsKp2fD1St8dxsPSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=fLI0k7RJ;
	arc=none smtp.remote-ip=216.40.44.12
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFC0E606A331;
	Thu, 10 Dec 2026 14:23:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFC0E606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=fLI0k7RJ
Received: from omf20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id C9885A06AD;
	Thu, 10 Dec 2026 14:23:34 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf20.hostedemail.com (Postfix) with ESMTPA id 08F8820026;
	Thu, 10 Dec 2026 14:23:14 +0000 (UTC)
Date: Thu, 10 Dec 2026 09:23:13 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: Borislav Petkov <bp@alien8.de>
Cc: Chris Down <chris@chrisdown.name>, Andrew Morton
 <akpm@linux-foundation.org>, "Liam R. Howlett" <liam@infradead.org>,
 Lorenzo Stoakes <ljs@kernel.org>, Jeff Xu <jeffxu@google.com>, David
 Hildenbrand <david@kernel.org>, Vlastimil Babka <vbabka@kernel.org>, Jann
 Horn <jannh@google.com>, Pedro Falcato <pfalcato@suse.de>, Mike Rapoport
 <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>, Michal Hocko
 <mhocko@suse.com>, Kees Cook <kees@kernel.org>, Andrey Vagin
 <avagin@gmail.com>, Alexander Mikhalitsyn <alexander@mihalicyn.com>, Shuah
 Khan <shuah@kernel.org>, Oleg Nesterov <oleg@redhat.com>, Masami Hiramatsu
 <mhiramat@kernel.org>, Peter Zijlstra <peterz@infradead.org>, Jiri Olsa
 <jolsa@kernel.org>, Thomas Gleixner <tglx@kernel.org>, Ingo Molnar
 <mingo@redhat.com>, Dave Hansen <dave.hansen@linux.intel.com>, "H. Peter
 Anvin" <hpa@zytor.com>, Andy Lutomirski <luto@kernel.org>, Catalin Marinas
 <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, Mark Rutland
 <mark.rutland@arm.com>, Huacai Chen <chenhuacai@kernel.org>, WANG Xuerui
 <kernel@xen0n.name>, Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt
 <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti
 <alex@ghiti.fr>, Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik
 <gor@linux.ibm.com>, Alexander Gordeev <agordeev@linux.ibm.com>, Christian
 Borntraeger <borntraeger@linux.ibm.com>, Sven Schnelle
 <svens@linux.ibm.com>, Vincenzo Frascino <vincenzo.frascino@arm.com>, Paul
 Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>, "Serge E.
 Hallyn" <serge@hallyn.com>, Jonathan Corbet <corbet@lwn.net>, Randy Dunlap
 <rdunlap@infradead.org>, linux-mm@kvack.org,
 linux-hardening@vger.kernel.org, linux-kselftest@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-security-module@vger.kernel.org,
 linux-trace-kernel@vger.kernel.org, x86@kernel.org,
 linux-arm-kernel@lists.infradead.org, loongarch@lists.linux.dev,
 linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org,
 linux-kernel@vger.kernel.org, kernel-team@meta.com, sashiko-bot@kernel.org,
 Jiri Olsa <olsajiri@gmail.com>
Subject: Re: [PATCH v4 0/4] mseal sysmap: Choose system mapping sealing at
 boot
Message-ID: <20261210092313.78d1a4a0@gandalf.local.home>
In-Reply-To: <20261210015921.GGaxoHed-JVVbEFUVN@fat_crate.local>
References: <cover.1796862702.git.chris@chrisdown.name>
	<20261210004620.GDaxn2XBext3fuAx1Q@fat_crate.local>
	<20261209203133.6942f991@robin>
	<20261210015921.GGaxoHed-JVVbEFUVN@fat_crate.local>
X-Mailer: Claws Mail 3.20.0git84 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspamout07
X-Rspamd-Queue-Id: 08F8820026
X-Stat-Signature: y7x3at1few65zwmtr1iq5sngtww7qd7t
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX19LjxoRi/kQwDFzjFi3fhR/xd4Anlxik7w=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=/fj/iu+jELi/xzuJ8E+37o7ArpZCwWGRvm9D0N4Deqk=; b=fLI0k7RJAcDueK5/d24Ybf9vp+dZGdyay5zoRa6cs0/bHchWTCXKHQoHdkb8vr2DbulkPkpmVOjUSTPc9Z64oxJ9KFV2T5l8ZRFgu9yK41/fxUP8/I4ifOejLaVGhHuepI9641L+tHSKiUUh0+lPKDmd7Ic2HkZJ1/o4Ax4zDnY=
X-HE-Tag: 1796912594-31325
X-HE-Meta: U2FsdGVkX1/kvnAFk0ZbgnaJkZFHDaMQ+ajfMq+1K6joi4ryR28OJk17mlPm7k5PIzssBgDW67wU/V8bPaMnySMdeLJArtHcBqec70oHARggCrwyxVPhS27MM7H0cFxa4nk09ShHQ6yz7HdyX/XhkNa/xPa18bOES5W9S8nrn3SNFu2f7jACBMpvgqdYeODzHBRVwjHgRjRobvPfEXMItkT02bt0Gz33e0GicRFZmoNozhmtA9ck1MPPTGg82uXrZ5MND7z16cJ2xwQsXt1ddE6T4erjqmYgbQSw1MUavWnVgjFVbNMSEsGD5vBBVoBX

On Wed, 9 Dec 2026 17:59:21 -0800
Borislav Petkov <bp@alien8.de> wrote:

> People have gone nuts with that LLM gunk and trust it almost blindly. Yeah,
> yeah, it does find a lot of sh*t but sometimes it is just way off.

Yep. But it does help in the review workload for me. When I see sashiko
responses to new patches, I'll read them before reading the patch to make
sure that sashiko's reviews are not bogus, and let the author know if they
are. But if sashiko's reviews are fine, I just wait for another version
before even looking at the patches. I'll read the change log to see if the
work is useful or not, so the author doesn't do too much work fixing
sashiko issues when I'll nak it anyway ;-)

> 
> No matter what, the only thing that holds true is that a human needs to look
> over. So yeah, it sure does help with review but at the end, one needs to
> review the review. I am sorry but this is the experience I'm making in recent
> months.

Agreed, but I've been of the mind set that the human looks at the code
*after* AI has finished the review. A human should look at the AI comments
to make sure they are not bogus, but when the AI has comments, that patch
falls to the bottom of my priority list until those comments are addressed.

> 
> Because even if it says "all good", it still doesn't have the creative
> thinking to actually even question a patch and say: why are you even doing
> this?!? This is a totally stupid thing to do, you should do it this way
> instead, or, no, don't bother doing this at all, this is not going to happen.

Agreed. But I have stopped having to tell people to fix the stupid things,
which AI has been good at telling them about. But at the end, it is a human
that makes the final decision.

> 
> Unless we decide to relinquish control and we all can go shopping and let AI
> do everything. I pity the humans who would do that...

One thing I've started noticing is the AI code tends to be harder to
maintain. One specific thing it loves to do is to duplicate code all over
the place. I guess it could be taught not to do that, but for AI, duplicate
code is not an issue. But for us humans, if we make a change, we need to
know where those duplicates are. Having helper functions is much better.

That is just one example. I'm sure there's more where AI's code generation
is great for the current environment, but it may not be best for adapting
for later changes (unless a human tells it to).

-- Steve
