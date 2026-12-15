Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797333653;
	b=G7Vz8yED752n/jJe7Th7TdrM0ftuhYXAapw3AgTgpfUs2N+WKNtNAlzPVFjP/TTf23vt
	 yIhwGSJVbYY7pS39jiX295lwvDvGAm4b8OMQpc8teryJ7Msc2PU6vewHdG9WGKPN2KTFR
	 DQI9M+6r6pZjLayDeArSKWo2wGhIJI0GN/S2m8xst7o02eZV4jtlA81qDy1GDxfbWa/0G
	 23Pk1G4wbXdXlJjh9BX3AT6USYhoLlgUq2mfawtN4kR0coP8O2bo23e25Z1rdRp7hIvkv
	 uGjrbELPorxDwjVQH0XYn3u9fHw7V8Ufrem2Lsis58SGYG9dx+nvcfxhMnrsJOrYqvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797333653;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=4+RGVEGYwSZXQMEJr5gdorN86uX5mSPK9VzQeP0Gf4c=;
	b=xyyhxJDYqn8WzXGF3ua8MXLSvOQTOm1rjz+ScBP2z+EcSGgd+jjaWgeqVVdB2k0wj2Tb
	 M76XA3BkCLGomCcXm09n/09x5IHltGZ/BWZ8oo8h8kPu3dVoB+hwMSXrcI69tI/Tzr6YG
	 8UQfJivTLqq4H56PUQlL9DV2/0zj005ePunMgijHbBsxXyBxR5MPOt3TY8vXP/bO51NTz
	 J5L9GRTMSgkXbh24duwOq78YsR4zFxfxhH1inflXOXLT55tbjbzGDQsQ3GeSzJoMSJFG+
	 4c1aNWo4t0bp/Vno7kvcoUFwk7UFGXODkdHLftl8o2uDXfgvLjHkMi3DIHhxugX+43g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IZw8b1Y6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AB6E606A31D;
	Tue, 15 Dec 2026 11:20:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IZw8b1Y6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE2D71F00936;
	Tue, 15 Dec 2026 11:20:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797333652;
	bh=4+RGVEGYwSZXQMEJr5gdorN86uX5mSPK9VzQeP0Gf4c=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=IZw8b1Y6ZpXnQHog1FhxqBGGbjpDWT/iNyjqJLvry1cLIuz5IuJeCwoABad1LeMd1
	 XskC2SJVPS8rWmddfa7ufJZevtFk9/pLQXDu0wqlNnG/oMhvfbw5OjgHaujcsHeaBd
	 +ruIm1vr9VCiNSIkL83BTt6+R6CVkgkIM+KpjFAqLxL3OFwqBtIdWZu+JW9UCl2Pf+
	 9rYcu6hfhmA7CVWeb05gV7RnbaRUrZGYPP4MsTrJLOsoel0mZpnrSvEyq7oiXigqVC
	 n3Sqy7jC2nI41YiDHPIJa2i9HW9aun5xasBC7y/zzyNLAXL9Xu9Agkk06so5R3AhoV
	 yj0yZTwQIECFg==
Date: Tue, 15 Dec 2026 11:20:37 +0000
From: Lee Jones <lee@kernel.org>
To: "Srivatsa S. Bhat" <srivatsa@csail.mit.edu>
Cc: Jassi Brar <jassisinghbrar@gmail.com>,
	Michal Simek <michal.simek@amd.com>,
	Saeed Nowshadi <saeed.nowshadi@amd.com>,
	Tanmay Shah <tanmay.shah@amd.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
	Heinrich Schuchardt <heinrich.schuchardt@canonical.com>,
	Anup Patel <apatel@ventanamicro.com>,
	Conor Dooley <conor.dooley@microchip.com>,
	Caleb James DeLisle <cjd@cjdns.fr>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Herve Codina <herve.codina@bootlin.com>,
	Chris Packham <chris.packham@alliedtelesis.co.nz>,
	Markus Stockhausen <markus.stockhausen@gmx.de>,
	Sander Vanheule <sander@svanheule.net>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Sudeep Holla <sudeep.holla@kernel.org>,
	Ulf Hansson <ulfh@kernel.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Christian Loehle <christian.loehle@arm.com>,
	Anup Patel <anup@brainfault.org>, Atish Patra <atishp@rivosinc.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Mike Leach <mike.leach@arm.com>,
	James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Yeoreum Yun <yeoreum.yun@arm.com>, Radu Rendec <radu@rendec.net>,
	=?iso-8859-1?Q?Bj=F6rn_T=F6pel?= <bjorn@rivosinc.com>,
	Pavel Machek <pavel@kernel.org>,
	Griffin Kroah-Hartman <griffin@kroah.com>,
	Lukasz Luba <lukasz.luba@arm.com>,
	Jens Wiklander <jenswi@kernel.org>,
	Sumit Garg <sumit.garg@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Zqiang <qiang.zhang@windriver.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>, Jiri Olsa <jolsa@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	Guo Ren <guoren@kernel.org>, Mao Han <han_mao@c-sky.com>,
	Mete Durlu <meted@linux.ibm.com>,
	Heiko Carstens <hca@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Sven Schnelle <svens@linux.ibm.com>, linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	Palmer Dabbelt <palmer@rivosinc.com>,
	linux-riscv@lists.infradead.org, linux-mips@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-renesas-soc@vger.kernel.org, linux-pm@vger.kernel.org,
	coresight@lists.linaro.org, linux-leds@vger.kernel.org,
	op-tee@lists.trustedfirmware.org, linux-perf-users@vger.kernel.org,
	linux-csky@vger.kernel.org, linux-s390@vger.kernel.org,
	Prasanna Kumar T S M <ptsm@linux.microsoft.com>,
	Saurabh Sengar <ssengar@linux.microsoft.com>,
	Thara Gopinath <tgopinath@linux.microsoft.com>
Subject: Re: [PATCH v2 10/15] leds/trigger/cpu, hotplug: Update name &
 callbacks to match their hotplug states
Message-ID: <20261215112037.GX4353@kernel.org>
References: <20261208-fix-cpuhp-state-names-v2-0-c358f263e6de@csail.mit.edu>
 <20261208-fix-cpuhp-state-names-v2-10-c358f263e6de@csail.mit.edu>
 <20261208100152.GS12361@kernel.org>
 <ayEcw7JiXovulerM@csail.mit.edu>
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
In-Reply-To: <ayEcw7JiXovulerM@csail.mit.edu>

On Tue, 15 Dec 2026, Srivatsa S. Bhat wrote:

> Hi Lee,
> 
> On Tue, Dec 08, 2026 at 10:01:52AM +0000, Lee Jones wrote:
> > I'm not against the patch necessarily, but all of your subject lines are
> > whack!  Please use Git and align with the subsystems that you're
> > submitting to:
> > 
> > `git log --oneline -- <subsystem>`
> > 
> 
> Thank you for the review! Even Sashiko suggested using a subject prefix like
> this for this particular patch: "leds: trigger: ledtrig-cpu:". I'll make that
> change in the next version.
> 
> (However, git log for this particular file does show at least 3 other upstream
> commits which used the same prefix that I used originally (leds/trigger/cpu),
> but I guess they were probably the odd ones out rather than representations of
> the accepted convention for this subsystem).

Those are probably old.

Use <subsystem> instead of <file>.

-- 
Lee Jones
