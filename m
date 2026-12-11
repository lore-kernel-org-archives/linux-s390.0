Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797029624;
	b=yti0PGxTZDhIZY31SvjtswRYwPsoYvruyMeIIqHlqbj67P2GMMjS5XRe53Li3DtzkM6l
	 x0kLhduiB+FH2A56Lm3+CiGDojFLwtklweJ7MM+Ho1DGY/NFwNNdKrKawX31h8HA0LExI
	 tSLuDTCjI0d/6PTVDEtAT9OpqY0bcjwlr4IqXLePgvBmGtkYHSrUKZM6b4lS04zQAuMBG
	 mVhoUiBQ2O7ue3jkwbIdzo+n403L5kMXRHLTjtCT6RoTyQkN0QqZdCR7XBN7JMVYtyDGi
	 7DjtsX86lWn9e1/Lwf4ZSPBjTMQhHmYQZUEtW/fNhPPkmyHxEcxRYI2Gg2vimRa1bxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797029624;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=DYe6zg1TdQqoEuwe1kxbgVD7IOjgscZG089KPPLehRw=;
	b=iloHO9tIagrDmHvpHD/qIMxz/89XT6lOpCKUaSgZzJPDrPj0vawEU6M3wz8vuQyr+Zgd
	 E4SJJ4xyiPkzqSRtBQ53PyZNia7d9/1bSWxxYB25tZOurAqgJ98/A9/QZfJ+dbBJTRhHR
	 KG1CUt3Q0sl86DU31buABYHWc3Ks+ezSQFsFEiCKLakNzP6hq6Vj75SfuxR7MwjxTEDWW
	 ntcCZwFGbXPLLmEQsuDxABXIv/KwFmEruPFFQUHHxruKSx83NzCoR1kxGz5uaOMO+puTH
	 vLqD9ZTmGJFKxWUfhXgn59H9Sq/cEA7h2M4ziYOwpvwd36YTvH+Jp40fYqr8Hq/Jp7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GJzcBafD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69CF2606A31A;
	Fri, 11 Dec 2026 22:53:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GJzcBafD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0C03C1F01564;
	Fri, 11 Dec 2026 22:53:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797029624;
	bh=DYe6zg1TdQqoEuwe1kxbgVD7IOjgscZG089KPPLehRw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=GJzcBafDwFduZgac8n3uT82UJVJXMtyBP7xnlShY3rx9BC4pOZXMdJ59t5Ln51oVW
	 WJ0mOXUeEfElygCuh3XSAGTPYfLBLXj0ijkwwyPzIyNxZ8HOt9tPsQlaYaimvYAxQB
	 AzQRF3Dd2elNP0RCYMREAVnQ/SeKydGmtPz+gf/NX/h20l/oHTz/OV9Q5/7XnBpW8B
	 ieGWPbUjB/3h65qcW7lZZgnUr9NURAgvV5DzYaE77Rv0MX1p/vTkD7iSuAHK/Z/x8/
	 e5ChHBwS3kwejAElwR1OzavH8EKWzAM5hu9pBslBNzQuY08utG9zcGoMcyk79Rx6ER
	 EZ5N/9IpBZtQg==
Received: by traversing.sirena.org.uk (Postfix, from userid 1000)
	id 2B77C3684110; Fri, 11 Dec 2026 18:35:05 +0000 (GMT)
Date: Fri, 11 Dec 2026 18:35:05 +0000
From: Mark Brown <broonie@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>
Cc: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
	Borislav Petkov <bp@alien8.de>, Chris Down <chris@chrisdown.name>,
	Andrew Morton <akpm@linux-foundation.org>,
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
Message-ID: <0922eeff-a41c-492a-bfd2-caceff807137@sirena.org.uk>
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
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="+tBbrTcMajPGfh+F"
Content-Disposition: inline
In-Reply-To: <20261211114524.5ce24fe2@gandalf.local.home>
X-Cookie: A watched clock never boils.


--+tBbrTcMajPGfh+F
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Fri, Dec 11, 2026 at 11:45:24AM -0500, Steven Rostedt wrote:
> "Lorenzo Stoakes (ARM)" <ljs@kernel.org> wrote:

> > I mean I'm glad that works for you, as above absolutely the complete opposite in
> > my experience.

> > You end up with MORE to review, MORE volume, and I find the people are more
> > difficult to deal with because they just respan 7 times (or more likely
> > their LLM did) for sashiko.

> I also use patchwork, and only look at patches that are in patchwork. I
> ignore most the stuff in my INBOX. This makes it really nice for those that
> send you 10 different versions in one day, because patchwork only shows you
> the last version. All the other ones are marked "Superseded". You can look
> at them if you want, but by default, they are hidden.

I'm doing a similar thing with b4, IME that works a lot of the time but
over the broad base of submitters doing weird or unusual things you
inevitably get a bunch of things where new versions don't get identified
as new revisions of an existing thing.  The failure mode with b4 is a
bit worse here in that you have to manually track things so you do have
to pay attention on the way in (but equally thanks to the subsystems I
maintain I get CCed on a fairly large volume of things that are of no
relevance to me so the initial triage is helpful).

> > My inbox is already a disaster and I dropped all my reviewerships over this
> > AI flood (I simply don't have the bandwidth or sanity for that), and yet
> > there is more and more.

> Hence why I use patchwork. I tell people, if they don't Cc'
> linux-trace-kernel, it doesn't exist for me. Now for the patches that don't
> go there, I still have my internal patchwork that reads my INBOX and it too
> only shows me the last version.

The volume is a real issue no matter what.

> > I would suggest listening to those of us who've been dealing with this for
> > months and months and are somewhat at the end of our tether with it.

> > And again, I'm glad that somehow works for you, but all my experience of
> > this is the complete, diametric opposite.

> Perhaps its the tooling you are using. I've given up using my INBOX as a
> patch receiver long ago. I'll still go through it and reply, but I skip a
> lot unless I know the person sending the email. Which is why it hasn't
> bothered me. Yeah, it's annoying going away from your desk and coming back
> with over a 100 email patches. But I use claws-mail which has a quick
> keyboard shortcut to select a thread as "read" and I move on. I'm told mutt
> has similar features.

Part of the trouble is that if you're working with a popular subsystem
(in my case mainly due to lots of driver code, in Lorenzo's case I think
more an area where people have plenty of exciting new ideas) the volume
of things that are sensibly directed is just very high.  Even after
dedupling I can see 50 new serieses over a weekend that actually need
some attention, a lot of those are just simple standalone patches so
relatively easy to handle but still.

> > The human pass is critical, a human brain is critical.

> > 	AI + SKEPTICAL expert = force multiplier.
> > 	AI + anything else = complete f-ing disaster.

> > I deal day-to-day with this crap, banging my head against the wall
> > wondering why I'm having to put up with it.

> Unfortunately because it's here to stay. We need to come up with ways to
> handle it. Banning it will only postpone the inevitable.

I imagine at some point people will notice the econonics of the
situation which is likely to help a bunch here.

--+tBbrTcMajPGfh+F
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQReagvpf3TrrA7BoYYv73Ows9A4iQUCaxxCUQAKCRAv73Ows9A4
iQSTAQCzskLAYedoDLmKf+DuEEfuXsmk+ir0TEDWwne1Ywr/zgD/ddio46/XbZdV
bmNy363UVCNgoQSq8ZPwar5Kn73VbwU=
=OZe+
-----END PGP SIGNATURE-----

--+tBbrTcMajPGfh+F--
