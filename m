Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=128.30.2.78
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797332223;
	b=CNpauOAA9EbGIXW4ZJEO2dMq054U07quD7pUAlpYM1XGvDreLKvXN4RVIOMeMca3epbs
	 2f7XMW4h/VBSBAPdye8U8osoWvwXCqOTo+aJ5Q7sF9F+opHSY5RpFy1D6tz9klbzIc637
	 7IE4SPvcZ/WUnXyVtFHRMCaFJBQMl5/7ZSjqfGgTws8SqJdySXT36mSQ3ntvtprNlPnKL
	 azuMDJsxhAQ9pQ8lPoA02+i9/hLZmiHVqEa/33jDEvS1QcJbOcO00WgT9+5cpik/D0LqB
	 ci+45XPXxYj1yuVpRXoyXgFzmSDj+vFgW/5iPI7S9n7SK+fq9VqhCYQyAVsFyTHD8Zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797332223;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=pI2yx7B7RgdoduBDR2VG+OLJAmeKMvyPMdtidILJHSs=;
	b=NrhVLa9+47s8uoBm3XbMqDhrST/AJZVhNoKlrYLLmoGJGM2PhyQkDR+z2+TtwGFxU+8q
	 tnKD3nr8H5PBiQfqw3yxyT3Cel1MiAfwQFA04zSAyfjdTRM4eCFz4VTVoYjkAnrFyq8EZ
	 eScUOdqQt3mqJgRbcmUDZnrhP8cX23Os3fRE3ipa+BBmbVka3Y8UGSoJKVHo7B0kqHc8T
	 9rWvBS0dL2uJlOZ3TiHe/N9IXb0kwSYTxpmUt5bgdiUlEGp9Pr8ZC3zZslZg4gpJlqZdF
	 L1uaQwuY1wUK8tnkk6ooyCneg0FFhlkDv9es5rP60NFwLO8oH0r+w4rxsgGB2B3iG7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=csail.mit.edu;
	spf=pass smtp.mailfrom=csail.mit.edu;
	dkim=pass header.d=outgoing.csail.mit.edu header.i=@outgoing.csail.mit.edu header.a=rsa-sha256 header.s=test20231205 header.b=yToEsoFz;
	arc=none smtp.remote-ip=128.30.2.78
Received: from outgoing2021.csail.mit.edu (outgoing2021.csail.mit.edu [128.30.2.78])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96693606A31F;
	Tue, 15 Dec 2026 10:57:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96693606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=csail.mit.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=csail.mit.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outgoing.csail.mit.edu header.i=@outgoing.csail.mit.edu header.a=rsa-sha256 header.s=test20231205 header.b=yToEsoFz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=outgoing.csail.mit.edu; s=test20231205; h=In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
	List-Help:List-Unsubscribe:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=pI2yx7B7RgdoduBDR2VG+OLJAmeKMvyPMdtidILJHSs=; t=1797332222; x=1798196222; 
	b=yToEsoFzOmZZnOLR7xb2QFFuY0NsyuyjFt2ePJjvzAnXJXmeZiCFr4KW3H1q8+i+CfN0oPfxW5J
	ofUL1Bb2WuD6+L4bnrvZghngATeJGFc1XTYvDWhuCT516FebkznhqaEASrKnDYS+whAIRSCDq60IM
	D5L54NjeybYZOsFnqMa/oDtxkCFkn96WguFpN3mDIQa9cQEZubBoEbppmaBNaARc98VPitJvm4xMY
	p7OQOJEr9PDU6hm0Rozac4dNhGYUOgte6b/DhJm1v53+YkR5XUd7qe/xdTaWvAvdSNKarTzA+2PCl
	jt3/0XaiD4dXDeNWN489HBCFSR3esXDpI5kA==;
Received: from [167.220.238.95] (helo=csail.mit.edu)
	by outgoing2021.csail.mit.edu with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.95)
	(envelope-from <srivatsa@csail.mit.edu>)
	id 1xdQCr-009DgX-1E;
	Tue, 15 Dec 2026 05:56:29 -0500
Date: Tue, 15 Dec 2026 16:26:03 +0530
From: "Srivatsa S. Bhat" <srivatsa@csail.mit.edu>
To: Lee Jones <lee@kernel.org>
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
	=?utf-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@rivosinc.com>,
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
Message-ID: <ayEcw7JiXovulerM@csail.mit.edu>
References: <20261208-fix-cpuhp-state-names-v2-0-c358f263e6de@csail.mit.edu>
 <20261208-fix-cpuhp-state-names-v2-10-c358f263e6de@csail.mit.edu>
 <20261208100152.GS12361@kernel.org>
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
In-Reply-To: <20261208100152.GS12361@kernel.org>

Hi Lee,

On Tue, Dec 08, 2026 at 10:01:52AM +0000, Lee Jones wrote:
> I'm not against the patch necessarily, but all of your subject lines are
> whack!  Please use Git and align with the subsystems that you're
> submitting to:
> 
> `git log --oneline -- <subsystem>`
> 

Thank you for the review! Even Sashiko suggested using a subject prefix like
this for this particular patch: "leds: trigger: ledtrig-cpu:". I'll make that
change in the next version.

(However, git log for this particular file does show at least 3 other upstream
commits which used the same prefix that I used originally (leds/trigger/cpu),
but I guess they were probably the odd ones out rather than representations of
the accepted convention for this subsystem).

Thank you!

Regards,
Srivatsa

> On Tue, 08 Dec 2026, Srivatsa S. Bhat (Microsoft) wrote:
> 
> > The CPU LED trigger registers its CPU hotplug callbacks at
> > CPUHP_AP_ONLINE_DYN, but names the state "leds/trigger:starting".
> > This is misleading because the 'starting' suffix denotes the earlier,
> > interrupts-disabled STARTING section, and not the ONLINE section.
> > 
> > Rename it to "leds/trigger:online", following the naming convention
> > documented in Documentation/core-api/cpu_hotplug.rst.
> > 
> > Also, rename the registered CPU hotplug startup and teardown callbacks
> > to match the states that they are associated with.
> > 
> > No functional change intended, except for the update to the name string,
> > which gets reflected in sysfs output and instrumentation.
> > 
> > Reviewed-by: Prasanna Kumar T S M <ptsm@linux.microsoft.com>
> > Signed-off-by: Srivatsa S. Bhat (Microsoft) <srivatsa@csail.mit.edu>
> > ---
> >  drivers/leds/trigger/ledtrig-cpu.c | 8 ++++----
> >  1 file changed, 4 insertions(+), 4 deletions(-)
> > 
> > diff --git a/drivers/leds/trigger/ledtrig-cpu.c b/drivers/leds/trigger/ledtrig-cpu.c
> > index 679323c2ccda..5e3cb6c98843 100644
> > --- a/drivers/leds/trigger/ledtrig-cpu.c
> > +++ b/drivers/leds/trigger/ledtrig-cpu.c
> > @@ -120,13 +120,13 @@ static struct syscore ledtrig_cpu_syscore = {
> >  	.ops = &ledtrig_cpu_syscore_ops,
> >  };
> >  
> > -static int ledtrig_online_cpu(unsigned int cpu)
> > +static int ledtrig_cpu_online(unsigned int cpu)
> >  {
> >  	ledtrig_cpu(CPU_LED_START);
> >  	return 0;
> >  }
> >  
> > -static int ledtrig_prepare_down_cpu(unsigned int cpu)
> > +static int ledtrig_cpu_offline(unsigned int cpu)
> >  {
> >  	ledtrig_cpu(CPU_LED_STOP);
> >  	return 0;
> > @@ -163,8 +163,8 @@ static int __init ledtrig_cpu_init(void)
> >  
> >  	register_syscore(&ledtrig_cpu_syscore);
> >  
> > -	ret = cpuhp_setup_state(CPUHP_AP_ONLINE_DYN, "leds/trigger:starting",
> > -				ledtrig_online_cpu, ledtrig_prepare_down_cpu);
> > +	ret = cpuhp_setup_state(CPUHP_AP_ONLINE_DYN, "leds/trigger:online",
> > +				ledtrig_cpu_online, ledtrig_cpu_offline);
> >  	if (ret < 0)
> >  		pr_err("CPU hotplug notifier for ledtrig-cpu could not be registered: %d\n",
> >  		       ret);
> > 
> > -- 
> > 2.43.0
> > 
> 
