Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797013184;
	b=xQNq6iapWD+Mob2INwoFAAulRnhK/wfXG6dCLN9FIXuZh6LFM1OmkaF6q8LVxuhL3ldd
	 sZ6DJcolzORuYZGyjiEV6S6mQ5rbThJUMeynSo69xP0oKLDiyDZygqat6hyRmz3wCQ5LB
	 wczLzDqXsYRAwrr3fZ24mp8W6txHJMI220oNx/zrhhZngsWwxuHdjSoetOjaB03NGjtNd
	 HZGvROyaxA1ih4WbsEJSqHVh5LIIzH0vZenpVvShJRfw3M/5vg7f0fl9PFj7wNJ78bf1n
	 xTpRqkK/vK8xudxD0LIIVmFt9JsOuWeXPkL4hbcoMn1NuJWE+40yLaSt7HjjYNnyNXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797013184;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ZeChLwZKmx0SjFlN0DekJSIC7aYMkyCBHDwRu82Vb40=;
	b=oP7HWhyEdgxbwnZnoK/UYoOlLdLWq6Vw/O+pBVF1zkMQ8ijETZUkXDTilnkNpF6DyGS/
	 5g5wpeYpT1GtFu9ddqKJ4WxnvzheAdNaPTAQ7233rFtto7WRI4uN+BCTV4ojcdgCW5A/x
	 9OC5GDT7Uqs/0SX5GeVzUlOHpTEd7Tnij5KoTKrtf9iK9xHRZeoqKqnCbdcae8cq/Y+D0
	 FTjx6RAmhVkcNFhtYZ7PlWywOnebjCbw1avPSasG4gNfxIAfw4t97gbBFAc9ltyyLKv4w
	 hydLOzNdBF9tKzpG8JQaIQzIoeMG2xeT+onQvyincABJf739i89YALru3HGs4cXAP+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b1WKKwYZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85034606A31A;
	Fri, 11 Dec 2026 18:19:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b1WKKwYZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C5C391F01562;
	Fri, 11 Dec 2026 18:19:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797013184;
	bh=ZeChLwZKmx0SjFlN0DekJSIC7aYMkyCBHDwRu82Vb40=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=b1WKKwYZsbKBFLXuA2Oz8cADI5etH/eDiBmSggt+RJksKLlYPwJcPcsZcX5JTU+kw
	 sBnpyWdDrfkozj071CTMGLrHltuQcGTR6eW53kfNxMMSLBNoYUmPIwLmLJQN9Tn+9+
	 15WkyAgzQzEz+ozBVg7EBs/+SImZbqVyx91kF5oyWk4fFlkpKfJlXu42aXD51GmjwD
	 foX5dtWO1SuKvyIS+YGdHUd8t4joEONZB/gOapPL2ohVyUUI4nV3frJA/0bp8hc9RF
	 FExnSXRSR4cNf5ocqCocu+8UdOCUpJG62whi4xhzkvkUX+2G6ySlHscwy+QAO+u+uB
	 +nKm7jAJOkaiw==
Date: Fri, 11 Dec 2026 18:19:26 +0000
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
Message-ID: <axw2Y8yWLYpODdz-@gremlin>
References: <cover.1796862702.git.chris@chrisdown.name>
 <20261210004620.GDaxn2XBext3fuAx1Q@fat_crate.local>
 <20261209203133.6942f991@robin>
 <20261210015921.GGaxoHed-JVVbEFUVN@fat_crate.local>
 <20261210092313.78d1a4a0@gandalf.local.home>
 <axq_lF4hftlq50IK@gremlin>
 <20261211114524.5ce24fe2@gandalf.local.home>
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
In-Reply-To: <20261211114524.5ce24fe2@gandalf.local.home>

On Fri, Dec 11, 2026 at 11:45:24AM -0500, Steven Rostedt wrote:
> On Thu, 10 Dec 2026 15:30:00 +0000
> "Lorenzo Stoakes (ARM)" <ljs@kernel.org> wrote:
>
> > TL;DR - (IMO...) Boris is right. Steven is confused.
>
> Funny, because I thought Boris and I are in agreement ;-)

Well that's good then :). Sorry for being a bit... exasperated here.

It's really aimed at the AI slop rather than you... :)

Also needing a holiday ;) clearly...

> > On Thu, Dec 10, 2026 at 09:23:13AM -0500, Steven Rostedt wrote:
> > Since we're chatting on a series I'm maintainer for, let me be clear - no
> > to this concept :)
> >
> > Based on my experience (and I'm getting exasperated trying to talk on AI threads
> > based on actual experience to what feels like a brick wall) this isn't the case.
>
> I'm sure you and I probably have different experiences here. The above is
> *my* workflow. I wasn't telling others what to do.

Right, sure. And I'm not saying I have it somehow objectively right or
something.

> > Sashiko is a very useful tool as a BUG CATCHER. It doesn't do REVIEW.
>
> Well, for me, the AI patches I get are mostly bug fixes, so Sashiko has
> been a very good reviewer on those. Because what happens is that the bug
> fix being sent to me can cause another bug, and Sashiko usually catches
> that.

Yeah that might explain some of the difference in experience
here. Obviously get plenty of those too in mm, but also feature series as
well.

>
> I haven't received many (any?) patches for new features. Where I can see
> this being a completely different story. If you are receiving AI patches

Yeah they're... quite something :)

> for new features, I'm sure you are getting crap you don't want. It's likely
> a "this feature handles my specific situation" where a real change would be
> something that should be much more broad. But people using AI likely don't
> know to do that.
>
> Thus, for the onslaught of AI patches I'm getting, I like the full AI
> review as I've had many more real bugs reported than "no that's not really
> a bug".

Well, the bug fixes have tended to be of very poor quality and thus increase
workload by needing to be taken over + reworked.

Have done several of those, some of which became unwanted rabbit holes :))

I think those can best be dealt with by being triaged and deferred to a
TODO queue.

> I also use patchwork, and only look at patches that are in patchwork. I
> ignore most the stuff in my INBOX. This makes it really nice for those that
> send you 10 different versions in one day, because patchwork only shows you
> the last version. All the other ones are marked "Superseded". You can look
> at them if you want, but by default, they are hidden.

Right, yeah. From next cycle VMA gets its own tree so myself + my
co-maintainers can figure something out to help there :)

>
> >
> > My inbox is already a disaster and I dropped all my reviewerships over this
> > AI flood (I simply don't have the bandwidth or sanity for that), and yet
> > there is more and more.
>
> Hence why I use patchwork. I tell people, if they don't Cc'
> linux-trace-kernel, it doesn't exist for me. Now for the patches that don't
> go there, I still have my internal patchwork that reads my INBOX and it too
> only shows me the last version.

One can also (ironically) schloppen scripts for finding missed stuff via
lei :)

>
> >
> > >
> > > >
> > > > Because even if it says "all good", it still doesn't have the creative
> > > > thinking to actually even question a patch and say: why are you even doing
> > > > this?!? This is a totally stupid thing to do, you should do it this way
> > > > instead, or, no, don't bother doing this at all, this is not going to happen.
> > >
> > > Agreed. But I have stopped having to tell people to fix the stupid things,
> > > which AI has been good at telling them about. But at the end, it is a human
> > > that makes the final decision.
> >
> > Honestly, your recent posts sound like you just woke up yesterday and
> > noticed the AI slop problem.
>
> No, I've been talking about this all year too. I'm the one that first
> brought up that we need a tag to notify maintainers that a submission was
> created by AI. My recent post was about me for the first time using AI for
> a patch and realizing that it really did all the work. It had nothing about
> being on the receiving end but everything to do with being on the sending
> end.

Sorry for putting it so bluntly, but it sounded like you had almost only
just encountered this stuff. Perhaps I'm just jealous of somebody in that
position :)

Maybe you not having used them on the other side + having fewer or no
non-fix series (though the fix series are also pretty much hideous, sadly).


>
> >
> > I would suggest listening to those of us who've been dealing with this for
> > months and months and are somewhat at the end of our tether with it.
> >
> > And again, I'm glad that somehow works for you, but all my experience of
> > this is the complete, diametric opposite.
>
> Perhaps its the tooling you are using. I've given up using my INBOX as a
> patch receiver long ago. I'll still go through it and reply, but I skip a
> lot unless I know the person sending the email. Which is why it hasn't
> bothered me. Yeah, it's annoying going away from your desk and coming back
> with over a 100 email patches. But I use claws-mail which has a quick
> keyboard shortcut to select a thread as "read" and I move on. I'm told mutt
> has similar features.
>
> Masami used AI to create his own custom email client that does all sorts of
> shortcuts. I need to get that from him.

I've done a lot of this, and it doesn't change the volume problem.

We're changing how we work in mm that'll make ignoring easier, at least.

> Probably because mm gets many more patches that add enhancements than just
> bug fixes. The tracing subsystem gets mostly bug fixes. I probably can
> thank eBPF  for that, as when people want custom tracing, they most likely
> just create a eBPF program to do it for them and they don't need to modify
> the tracing subsystem.

I mean, the fix patches I see are still usually appalling, unless entirely
mechanical, really.

So really all the same stuff applies there, and also they tend to be more
duplicative, and you also get 'fixes' which are not fixes at all.

In a way I find they're worse, because you don't want to ignore actual bug
reports...


>
> >
> > >
> > > >
> > > > Unless we decide to relinquish control and we all can go shopping and let AI
> > > > do everything. I pity the humans who would do that...
> > >
> > > One thing I've started noticing is the AI code tends to be harder to
> > > maintain. One specific thing it loves to do is to duplicate code all over
> > > the place. I guess it could be taught not to do that, but for AI, duplicate
> > > code is not an issue. But for us humans, if we make a change, we need to
> > > know where those duplicates are. Having helper functions is much better.
> >
> > It's so much more than it is duplicative, in general it _can't write kernel
> > code to save its life_.
> >
> > Not unless it's _entirely_ mechanical.
> >
> > BTW I don't know why you write this in a tone like you're trying to save
> > the LLM's feelings though? 'But for us humans'? What?
>
> Heh, interesting take on my "tone". I have no care for an LLM's "feelings".
> The point of the above is that AI can likely handle crappy design better
> than humans can. But that's not an excuse to allow there to be crappy
> design.

Yeah sorry probably put it too bluntly, I mean to say 'for us humans' to me
seems to be almost sympathetic, as if we should tolerate the LLM generating
terrible code.

>
> >
> > Either kernel code is upstreamable or it's not, end of discussion.
>
> My comment above did not in any way, shape, or form, disagree with the above
> statement. So there's no discussion to be had. :-/
>
> My discussion was pointing out what AI can handle and what humans can. It
> was not saying that the Linux kernel should allow this shit because AI can
> handle it. Because what's in the kernel should most definitely be something
> a human can read.

Right OK, then agreed.

>
> >
> > >
> > > That is just one example. I'm sure there's more where AI's code generation
> > > is great for the current environment, but it may not be best for adapting
> > > for later changes (unless a human tells it to).
> >
> > Absolutely ludicrous. Whose feelings are you trying to save here Steven,
> > it's an algorithm??
>
> It's absolutely ludicrous that you think I'm talking about feelings! The
> above is stating that AI can only learn when a *human* teaches it. I'm
> using "human" to point out where humans are needed. It has nothing to do
> with being *nice* to a bot. :-p

:)) I mean I guess what I was saying was...

>
> >
> > 'It may not be best for adapting for later changes' IT ISN'T
> > UPSTREAMABLE. It's crap.
>
> Boy, you really are misreading what I'm talking about.

... let's be blunt about the situation.

The more constructive way to put it perhaps (sorry) is that this feels a
little couched, letting this stuff off too lightly.

So rather than saying 'well AI tends to do X, Y + Z' I rather we say 'it
generates terrible code'. Of course, your experience might vary, but this
is what I've found.

I fear that being unclear risks kernel AI policy being itself unclear.

>
> >
> > The human pass is critical, a human brain is critical.
> >
> > 	AI + SKEPTICAL expert = force multiplier.
> > 	AI + anything else = complete f-ing disaster.
> >
> > I deal day-to-day with this crap, banging my head against the wall
> > wondering why I'm having to put up with it.
>
> Unfortunately because it's here to stay. We need to come up with ways to
> handle it. Banning it will only postpone the inevitable.

I wasn't suggesting banning it :) I mean here I say AI + _skeptical_ expert
= force multiplier.

And yes I agree we have to deal with it, I've spent quite a bit of time
engaging in AI threads with concrete proposals. I also (not sure if I said
here but to repeat if I did) think we'll find our way through it, but it's
going to be messy.

>
> >
> > Then I try to give input to AI threads where I have to SHOUT to even be
> > heard while people pontificate about AI this and AI that.
> >
> > And then I come to a thread on something I maintain here
> > and... yeah. Really looking forward to some time off quite honestly.
>
> Please take some time off and relax. You deserve it. It really sounds like
> this is taking a toll on you and I do care about how *you* feel.

Thanks that's kind of you to say. Sorry if I sound irate here, I mean I am
irate, but at the schloppers more than anything/anybody else...

--
Cheers, Lorenzo
