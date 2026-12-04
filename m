Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=128.30.2.78
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796407103;
	b=aLhYNWn9hJC6p93vBhhfXaa/ZQvn8fuuyaDu8lU9ydxqCNBQ4lIRwMWgRJ5FM3CN55EN
	 koRupvyw1rRQK98lrJTwwdoG5UkAlCho3ah/sfWIFJhyZv5JnJ0kDlWp1JoK9KJ6M/Pqd
	 TcJEHsxm4fLfhzfizMN8OPvPDH4YMoHXnKmBmC0Rd7Z4SZV618Y1hL0nL5DsGrP/9twC3
	 TRFms8FutNmuGY/7GPByLlo2pFEVpsGsw5dDUOER2uFoYbyZkD3uo+8XLAcLJehLMOptR
	 bfP80SD+OFUqXeazU9LJvovdNuyhaARwQwOMVf/wK2dRbwb0+q8/5/K0Ez8nHAb9QuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796407103;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=WEz6He6c4SyGFIIfTT3qkPHMIz7ujBfr9oYtu1usKUI=;
	b=oaP1iABJk7OAQiUW+0A+bsn37dcaWbvBQJkZZNfw91NlrOSwP47Ygqmm6GM1bZ/rv8lw
	 ObY3fDEUaWD2PAYS5dlOqh5W+5YjwAKSQGt7YJ5Lz5FQK/u8JhQtnhDibmNNkLG4d75WN
	 NVU/XCB3W0vPaE1G34VwT/Vo+epsph9aoGe9JIVwn49k01LyF/sMZyyRWF/ShEc34joig
	 uxmOz0Pd5jP+HevhK48xSNtmRtVku19HfkEAiHMNZ7vCM81tLjHOi+20ZLQ/mM+cS07GK
	 vxXjhdBjLnq/KI8Kad09LuJHIKTHKX+7aAeGpdpam6yjnABnq4vpMpozHiz6MGp8eKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=csail.mit.edu;
	spf=pass smtp.mailfrom=csail.mit.edu;
	dkim=pass header.d=outgoing.csail.mit.edu header.i=@outgoing.csail.mit.edu header.a=rsa-sha256 header.s=test20231205 header.b=IBOsL97m;
	arc=none smtp.remote-ip=128.30.2.78
Received: from outgoing2021.csail.mit.edu (outgoing2021.csail.mit.edu [128.30.2.78])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECD06606A322;
	Fri,  4 Dec 2026 17:58:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECD06606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=csail.mit.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=csail.mit.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outgoing.csail.mit.edu header.i=@outgoing.csail.mit.edu header.a=rsa-sha256 header.s=test20231205 header.b=IBOsL97m
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=outgoing.csail.mit.edu; s=test20231205; h=In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
	List-Help:List-Unsubscribe:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=WEz6He6c4SyGFIIfTT3qkPHMIz7ujBfr9oYtu1usKUI=; t=1796407102; x=1797271102; 
	b=IBOsL97mCE+d18yU9tu993FF/ZO9mRxUpAkNSSK0TUdtAVlFkKkPyilBdfqKEQAEmO41Gac2nvA
	+WSZN8JqY0FybXm9Hy+DLGP0PNo31J2K4MW09Nhv2NgkbYUIGbG0TFFRKsqFu4yP5uVNUcqy58V0x
	0ti2LufplrCYzld9I54rLyGueGOvfR0HPS6gRA2UbA7IbQHooSh1Z9NOTa1lVhgJAZFbBBILq10tV
	xjQV6bop8Qjk0NBOrd3RnogRytxqW8564IUnEPFW6m+Zs4uIJEC7kpfgaE8R/peNVo7U1IwtpCtZr
	ZPlyIVq1sPbHQqIEewOMwOZDrRbDt5nVUQ/w==;
Received: from [49.207.236.45] (helo=csail.mit.edu)
	by outgoing2021.csail.mit.edu with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.95)
	(envelope-from <srivatsa@csail.mit.edu>)
	id 1xZXXP-006cvL-Jc;
	Fri, 04 Dec 2026 12:57:40 -0500
Date: Fri, 4 Dec 2026 23:27:18 +0530
From: "Srivatsa S. Bhat" <srivatsa@csail.mit.edu>
To: Thomas Gleixner <tglx@kernel.org>
Cc: Jassi Brar <jassisinghbrar@gmail.com>,
	Michal Simek <michal.simek@amd.com>,
	Saeed Nowshadi <saeed.nowshadi@amd.com>,
	Tanmay Shah <tanmay.shah@amd.com>,
	Tejas Patel <tejas.patel@xilinx.com>,
	Rajan Vaja <rajan.vaja@xilinx.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Abhyuday Godhasara <abhyuday.godhasara@xilinx.com>,
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
	Heinrich Schuchardt <heinrich.schuchardt@canonical.com>,
	Anup Patel <apatel@ventanamicro.com>,
	Conor Dooley <conor.dooley@microchip.com>,
	Caleb James DeLisle <cjd@cjdns.fr>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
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
	Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>,
	Griffin Kroah-Hartman <griffin@kroah.com>,
	Lukasz Luba <lukasz.luba@arm.com>,
	Jens Wiklander <jenswi@kernel.org>,
	Sumit Garg <sumit.garg@kernel.org>,
	Etienne Carriere <etienne.carriere@linaro.org>,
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
Subject: Re: [PATCH 08/14] irqchip/riscv-aplic, hotplug: Update name &
 callbacks to match their hotplug states
Message-ID: <axL-_nMyh8DfiOTG@csail.mit.edu>
References: <20261204-fix-cpuhp-state-names-v1-0-32e62361ce1d@csail.mit.edu>
 <20261204-fix-cpuhp-state-names-v1-8-32e62361ce1d@csail.mit.edu>
 <87ik19m1rp.ffs@fw13>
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
In-Reply-To: <87ik19m1rp.ffs@fw13>

Hi Thomas,

On Fri, Dec 04, 2026 at 05:47:06PM +0100, Thomas Gleixner wrote:
> On Fri, Dec 04 2026 at 00:46, Srivatsa S. Bhat wrote:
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
> > Fixes: 2333df5ae51e ("irqchip: Add RISC-V advanced PLIC driver for direct-mode")
> 
> That's a function name change. What is this actually fixing?

Agreed, this change doesn't need a Fixes tag. I got the same feedback from
Prasanna and Rafael as well for a few other patches in this series. I'm planning
to drop all the Fixes tags from this series in v2 (I'll wait a few days before
posting v2 to see if there is any other feedback to incorporate).

Thank you!

Regards,
Srivatsa
