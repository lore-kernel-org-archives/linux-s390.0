Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=128.30.2.78
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796407836;
	b=yfjQD//iQP5zvLvBDYAVyZ2lYiNzyJDhoG5BtXW49OZsIs9shi61bF9/PkZQwYKasJZd
	 HhCPNTyHplM9e19pkP0lRhTG1a+BF7iKpwVH8W+wb8eypHuXTEhCKatvOfBz6AyeZn+Wz
	 LpfAVAPYXoXj/qN9klyvEhMEwyFoU9nXhmcSl3tENDHziRxnB/K44ZSdJ6qvqA4WgTeNL
	 qnYUCcs6+SeqyhDZbLp1gOSjhOT1OUE7JHvtrjzUilBvx4MvIfQDYOiMBFV50Mq7IcWte
	 S39ZaY1Ir5NkR+RQ2Zlz4eqKMu5VhWSOrIV3HssEGa7FX2E53ihM5uslnel5JLXCWIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796407836;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=6scetMIt3ZjRO4iMKtRt/heGSVR+7qLXOjVwUfgWtDI=;
	b=DvT0vtuigqHG1lDazRJQURC2PHg5O+qV8xDUfEXTvud0QcFb+M86eXPstyqFzUd1vydU
	 NOryCXSVVGiLNXp+6Znbf77JAku74uj6p2OxiJCx2RHu9zhn4CPMRRpDd0r202AZ+ufG/
	 4pm7S4owKWXPALS3Ft1LKrmSq4OH0PRkJ2+G+mNHAPWiG5fmI/zX7TxgF6dC+uurJTblj
	 hEnGhMl8gZshtKLvgw8AoUYBNIgN4F09cJ8AxR4LGViUWQeNPImdQIUXPj8ubgOu9Hk+h
	 LNqMr256BtQnCbpGbBYLYJS+pVUPYrZ14Ubqx5Ovy+OkuGsydd/FgyLFwHaZkR31/lA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=csail.mit.edu;
	spf=pass smtp.mailfrom=csail.mit.edu;
	dkim=pass header.d=outgoing.csail.mit.edu header.i=@outgoing.csail.mit.edu header.a=rsa-sha256 header.s=test20231205 header.b=RZbjOyCe;
	arc=none smtp.remote-ip=128.30.2.78
Received: from outgoing2021.csail.mit.edu (outgoing2021.csail.mit.edu [128.30.2.78])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A18EF606A691;
	Fri,  4 Dec 2026 18:10:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A18EF606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=csail.mit.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=csail.mit.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=outgoing.csail.mit.edu header.i=@outgoing.csail.mit.edu header.a=rsa-sha256 header.s=test20231205 header.b=RZbjOyCe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=outgoing.csail.mit.edu; s=test20231205; h=In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
	List-Help:List-Unsubscribe:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=6scetMIt3ZjRO4iMKtRt/heGSVR+7qLXOjVwUfgWtDI=; t=1796407835; x=1797271835; 
	b=RZbjOyCenY4fKD/vA83sjTG0T/mdrZxbo6VN9/D1n5jbxbpK6i3Eg0F71mdkjqrVxGyXs2o49Xw
	AU7FDOzpSNhIT63be0jGFG/8rlKmAc6K6MzDdz0VA+O2K4bCULwoVgI13lIbBgqBopq9fxLhDUVvb
	caupNQ31WMrlHiarzDQ9QbEdUzT3U8VmsfYMAMByKY0keNnwKm9S1bO/r+SDKjQXp9nC7HVziQqDO
	igdIGKFCMxMswi52AVo4bJmnugz0U52jclX8mfI62q85ptG87oTp8DexYkqBBduuQbB2Lk4hltZYv
	d5kJXJ2KiJBGP5TpPXyk43P9eWeBUzCn7SIw==;
Received: from [49.207.236.45] (helo=csail.mit.edu)
	by outgoing2021.csail.mit.edu with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.95)
	(envelope-from <srivatsa@csail.mit.edu>)
	id 1xZXjJ-006fLB-GH;
	Fri, 04 Dec 2026 13:09:57 -0500
Date: Fri, 4 Dec 2026 23:39:36 +0530
From: "Srivatsa S. Bhat" <srivatsa@csail.mit.edu>
To: Prasanna Kumar T S M <ptsm@linux.microsoft.com>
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
	Saurabh Sengar <ssengar@linux.microsoft.com>,
	Thara Gopinath <tgopinath@linux.microsoft.com>
Subject: Re: [PATCH 01/14] mailbox/zynqmp, cpu/hotplug: Update name &
 callbacks to match their hotplug states
Message-ID: <axMB4AifGmzm7tpG@csail.mit.edu>
References: <20261204-fix-cpuhp-state-names-v1-0-32e62361ce1d@csail.mit.edu>
 <20261204-fix-cpuhp-state-names-v1-1-32e62361ce1d@csail.mit.edu>
 <8e395964-db20-464e-92e9-6e350a702202@linux.microsoft.com>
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
In-Reply-To: <8e395964-db20-464e-92e9-6e350a702202@linux.microsoft.com>

On Fri, Dec 04, 2026 at 11:24:45AM +0530, Prasanna Kumar T S M wrote:
> 
> 
> On 04-12-2026 00:46, Srivatsa S. Bhat (Microsoft) wrote:
> > The SGI setup registers its CPU hotplug callbacks at
> > CPUHP_AP_ONLINE_DYN, but names the state "mailbox/sgi:starting".
> > This is misleading because the 'starting' suffix denotes the earlier,
> > interrupts-disabled STARTING section, and not the ONLINE section.
> > 
> > Rename it to "mailbox/sgi:online", following the naming convention
> > documented in Documentation/core-api/cpu_hotplug.rst.
> > 
> > Also, rename the registered CPU hotplug startup and teardown callbacks
> > to match the states that they are associated with.
> > 
> > No functional change intended, except for the update to the name string,
> > which gets reflected in sysfs output and instrumentation.
> > 
> > Fixes: 6ffb1635341b ("mailbox: zynqmp: handle SGI for shared IPI")
> 
> This change doesn't introduce any functional change and doesn't fix a bug.
> Why "Fixes: " is added here, is it intentional? I have same question for all
> changes in this series.
> 

I agree, Fixes tag is not needed for this series; I'll drop it in v2.

Thank you!

Regards,
Srivatsa
