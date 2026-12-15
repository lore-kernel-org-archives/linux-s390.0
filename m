Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=128.30.2.78
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797331444;
	b=qE3HhAonAm/XvBaWF9jHN9kOPrXS5tLc2rRfgFuekg7dp4HfhZQY2CKUaMA8EIYcCjeL
	 lTlG9NnoApkPEBqIvS7B6+kClEEyHt1Xj8AMeKc6Ss6JMoapSyZzhXndtoFrs6z3YmTAK
	 7jMJnu1LDGpSUd4bzcN3V5hoM5yHcBhfew5m93rZrl2GgcU9sf0thWQPLl9jO9dMaFD3s
	 ouF4AyVFbAwMtlAsnej6gmeMb/Sz6Ynl6t70VCmw/oaE+MKHF9iz+cztsOVNftHftTS4h
	 VPCqD0K7QzipCOPSXuVyH5N37dp27HXLgyV/9joFLRjVa9SzyN01yyawnjZaBcRbMgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797331444;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=M+oe9aN4f/DOZgcyENj9Blc5mmv14Ggp/dNploSwhco=;
	b=2gI0Y+qA+ZwhL+TAeG70ghpQVT8m5XnOoGyWHYGro7KVT5sVQBZq5Ty5sKj1a+kxgvGO
	 SMqbDcGZ9wYZCZZM34zmQ/Kl11fuyHPoeqCjpVARkIVdxrcj6dGxU3w8jvmMnLG7Qvh25
	 qb0ufXRStuDzv+DcyB5PFzXY92oINvxdgNwyKcwtza9VTwL8rOQcuf1kITPNf5wkHlcUv
	 E0Ya0IlW7Sfi6F4QaZVYf3/3I/g3jWiy95AhptXJ1kDgnunUk84tILFm4ccnl84IU5HB8
	 +D3hnnD2rAj1Txike74ol0DQqZOhcq0VTfYMRIlMh5ifmIkg1xgZnyqZbEylztU4gEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=csail.mit.edu;
	spf=pass smtp.mailfrom=csail.mit.edu;
	dkim=pass header.d=outgoing.csail.mit.edu header.i=@outgoing.csail.mit.edu header.a=rsa-sha256 header.s=test20231205 header.b=UBBkU4ju;
	arc=none smtp.remote-ip=128.30.2.78
Received: from outgoing2021.csail.mit.edu (outgoing2021.csail.mit.edu [128.30.2.78])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0D4B606A68F;
	Tue, 15 Dec 2026 10:44:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0D4B606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=csail.mit.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=csail.mit.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outgoing.csail.mit.edu header.i=@outgoing.csail.mit.edu header.a=rsa-sha256 header.s=test20231205 header.b=UBBkU4ju
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=outgoing.csail.mit.edu; s=test20231205; h=In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Sender:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Id:List-Help:List-Unsubscribe:List-Subscribe:List-Post:List-Owner:
	List-Archive; bh=M+oe9aN4f/DOZgcyENj9Blc5mmv14Ggp/dNploSwhco=; t=1797331443;
	x=1798195443; b=UBBkU4juXEsplplhPqvWeFg8PRFnqIyU7wtG3oLqsamKPf7D7VlRYpNPaeBvW
	SvjI0/6w1pAmf7LkRvpZCBFFI/5v2/6nwEM6HVYqa08ehrfZv22IVudfJxpQ2LC9c7pESlNlqzhn/
	oDQyKxh6g2EyOxtaxNCNP/IUuEjtQtF0Uo18+d+6d+vyPHvcD2PrLPMKce0NPcalchlCtaQCXDuXF
	8mxF66KupRS4hz9ROL1nlWcGYDAFdo4Bj4yiquuaMzU+8Vxg/N/Q73IckkodTJq3B+dG1/G8h+HoH
	842koUY6C68ENiphV9FoaTlRNGrx0Xf6AUCvbySXtbd5hBCDsg==;
Received: from [167.220.238.95] (helo=csail.mit.edu)
	by outgoing2021.csail.mit.edu with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.95)
	(envelope-from <srivatsa@csail.mit.edu>)
	id 1xdPzk-009B4m-9W;
	Tue, 15 Dec 2026 05:42:56 -0500
Date: Tue, 15 Dec 2026 16:12:33 +0530
From: "Srivatsa S. Bhat" <srivatsa@csail.mit.edu>
To: Anup Patel <anup@brainfault.org>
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
	Atish Patra <atishp@rivosinc.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Mike Leach <mike.leach@arm.com>,
	James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Yeoreum Yun <yeoreum.yun@arm.com>, Radu Rendec <radu@rendec.net>,
	=?utf-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@rivosinc.com>,
	Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>,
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
Subject: Re: [PATCH v2 09/15] irqchip/riscv-aplic, hotplug: Update name &
 callbacks to match their hotplug states
Message-ID: <ayEZmfiNgTo7Fw7Z@csail.mit.edu>
References: <20261208-fix-cpuhp-state-names-v2-0-c358f263e6de@csail.mit.edu>
 <20261208-fix-cpuhp-state-names-v2-9-c358f263e6de@csail.mit.edu>
 <CAAhSdy3gnV=k0Q62r7cN-r32pkyZHujt-wMXyXH5pHkCnsFh+A@mail.gmail.com>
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
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAAhSdy3gnV=k0Q62r7cN-r32pkyZHujt-wMXyXH5pHkCnsFh+A@mail.gmail.com>

Hi Anup,

On Wed, Dec 09, 2026 at 05:34:19PM +0530, Anup Patel wrote:
> On Tue, Dec 8, 2026 at 2:02 PM Srivatsa S. Bhat (Microsoft)
> <srivatsa@csail.mit.edu> wrote:
> >
> > The APLIC direct-mode driver registers its CPU hotplug callbacks at
> > CPUHP_AP_ONLINE_DYN, but labels the state "irqchip/riscv/aplic:starting".
> > This is misleading because the 'starting' suffix denotes the earlier,
> > interrupts-disabled STARTING section, and not the ONLINE section.
> >
> > Rename it to "irqchip/riscv/aplic:online", following the naming
> > convention documented in Documentation/core-api/cpu_hotplug.rst.
> >
> > Also, rename the registered CPU hotplug startup and teardown callbacks
> > to match the states that they are associated with.
> >
> > No functional change intended, except for the update to the name string,
> > which gets reflected in sysfs output and instrumentation.
> >
> > Reviewed-by: Prasanna Kumar T S M <ptsm@linux.microsoft.com>
> > Signed-off-by: Srivatsa S. Bhat (Microsoft) <srivatsa@csail.mit.edu>
> 
> LGTM.
> 
> Reviewed-by: Anup Patel <anup@brainfault.org>
> 

Thank you for the review! But Sashiko flagged a different issue (and truncated
the CC list for some reason, which is why it didn't reach you and several others
CC'ed in this patch).

The AI review pointed out that there is a real underlying ordering bug here that
needs to be addressed, and one way to do that is to allocate a static STARTING
hotplug state similar to how it is done in irq-sifive-plic.c
(CPUHP_AP_IRQ_SIFIVE_PLIC_STARTING)

Sashiko's review feedback is reproduced below for context:
https://lore.kernel.org/all/sashiko-outbox-256005@kernel.org/

====

[Severity: High]
Should this move the APLIC direct-mode hotplug registration to a static
starting state instead of keeping CPUHP_AP_ONLINE_DYN?

On CPU offline, CPUHP_AP_ONLINE_DYN teardown masks RV_IRQ_EXT via
disable_percpu_irq() while the outgoing CPU is still online and targeted by
wired APLIC interrupts.  External IRQs are not migrated off that CPU until
CPUHP_TEARDOWN_CPU -> __cpu_disable() -> irq_migrate_all_off_this_cpu().

Across all intervening online teardown states, wired APLIC interrupts routed
to the outgoing CPU cannot be delivered, risking I/O stalls or CPU hotplug
deadlocks.

Symmetrically, on CPU online, smp_callin() marks the CPU online and
CPUHP_AP_IRQ_AFFINITY_ONLINE restores managed affinities before
CPUHP_AP_ONLINE_DYN unmasks RV_IRQ_EXT, allowing interrupts to be routed to
a CPU that cannot yet receive them.

Keeping CPUHP_AP_ONLINE_DYN also consumes a slot from the finite dynamic
state pool.  Like irq-sifive-plic.c (CPUHP_AP_IRQ_SIFIVE_PLIC_STARTING),
adding a static CPUHP_AP_IRQ_RISCV_APLIC_STARTING state would fix the
hotplug ordering.

====

At a high-level this feedback makes sense to me, but I don't know enough about
riscv/irq internals to critically evaluate the alleged bug and fix. Can you
please take a look and suggest how to proceed?

Thank you very much!

Regards,
Srivatsa

> 
> > ---
> >  drivers/irqchip/irq-riscv-aplic-direct.c | 10 +++++-----
> >  1 file changed, 5 insertions(+), 5 deletions(-)
> >
> > diff --git a/drivers/irqchip/irq-riscv-aplic-direct.c b/drivers/irqchip/irq-riscv-aplic-direct.c
> > index bfd11a884316..2b58db452824 100644
> > --- a/drivers/irqchip/irq-riscv-aplic-direct.c
> > +++ b/drivers/irqchip/irq-riscv-aplic-direct.c
> > @@ -181,7 +181,7 @@ void aplic_direct_restore_states(struct aplic_priv *priv)
> >                 aplic_idc_set_delivery(per_cpu_ptr(&aplic_idcs, cpu), true);
> >  }
> >
> > -static int aplic_direct_dying_cpu(unsigned int cpu)
> > +static int aplic_direct_cpu_offline(unsigned int cpu)
> >  {
> >         if (aplic_direct_parent_irq)
> >                 disable_percpu_irq(aplic_direct_parent_irq);
> > @@ -189,7 +189,7 @@ static int aplic_direct_dying_cpu(unsigned int cpu)
> >         return 0;
> >  }
> >
> > -static int aplic_direct_starting_cpu(unsigned int cpu)
> > +static int aplic_direct_cpu_online(unsigned int cpu)
> >  {
> >         if (aplic_direct_parent_irq) {
> >                 enable_percpu_irq(aplic_direct_parent_irq,
> > @@ -314,9 +314,9 @@ int aplic_direct_setup(struct device *dev, void __iomem *regs)
> >                          * interrupt on all CPUs
> >                          */
> >                         cpuhp_setup_state(CPUHP_AP_ONLINE_DYN,
> > -                                         "irqchip/riscv/aplic:starting",
> > -                                         aplic_direct_starting_cpu,
> > -                                         aplic_direct_dying_cpu);
> > +                                         "irqchip/riscv/aplic:online",
> > +                                         aplic_direct_cpu_online,
> > +                                         aplic_direct_cpu_offline);
> >                 }
> >         }
> >
> >
> > --
> > 2.43.0
> >
