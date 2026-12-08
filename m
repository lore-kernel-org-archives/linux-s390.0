Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796724129;
	b=id5aXP0UcuCAoFjrhmWzNHtiGqxZrbWd0X5dU4C+MdsEIAYKHI0co8ISyd1f+0kZluXR
	 TJjxaiK9lJH2cvsRlfaOuGqO+WEVYol5A6+4V3O39xS4Kt1NM1NFYbc3NlAQSHxgUnSr6
	 de7kOgM/Y1RxWXItuUeyDzjzxn+HvJEaVJjh3tQ8WolRtAWbzVUZshC8Rww3gF+pNMoPp
	 mKN/rLqK/x85QN8wj9PHBc2W8ZRjh6iZ3j+5GGZwSNBUVgMhugmS6gHW1v/zHLTzUoPjy
	 RZw9CI7oLY5biQJJcowFOegZ5ttHA83Yr0EhAHcFvFCil0qXXoh0xlBAyrw0voX40BQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796724129;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=FGzZTrbnM4Bku07dA7ishdsdxAawOct2uWyz/gjXGNs=;
	b=mlWe+zEUbkMnmG6QO/q8KAoAG2unkWuJT54tHurkW9lbevx4We6Rfwbrrq9EFuXAzXhC
	 6vXhQJS7KiFlyBeIKPeay1/TCHWTGnYUkKbnNwHZYzv5lIQuOz4uMN2Jd7NPnlj4oGfeB
	 l00lB5paQdYBt8IImJj06oD4aRrtD0+tUCBXVsh/mz+gUMT1jfwLsRg4IIodTLrvOpwnv
	 CEjbMIfGmgHEBmp8WaJ/k9fP62b/PLir7ICajpy6BhjpJNycFWitPL8I6pVHYNifGuURO
	 Fn7V2vQw4Lb/nV1DoohLQJaOsNJxwarhBrbaPlEh8U8XNKj719IA/AEjcNYSszuj6Ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VgdBOxrn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFD0A606A31D;
	Tue,  8 Dec 2026 10:02:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VgdBOxrn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A2CB91F00936;
	Tue,  8 Dec 2026 10:01:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796724128;
	bh=FGzZTrbnM4Bku07dA7ishdsdxAawOct2uWyz/gjXGNs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=VgdBOxrnFHeHaZwZbfLgMbKP/lLS1o7FidM5qCgHPHiw0Q89EkSPO1KSv8Svs++eI
	 58+lds1hTy3b3pbz8DKisiOhW+ilF9DAcLPfmonh71GklpvBDaOkVlxkSCc7qh8p6c
	 sZIS9HwBKNiJAad2C+mPLCcqk7jz65R6UmEjUsIERtAE0qKd6FS3MKWQPtgK4IAa2g
	 dciG25y1PV/l9yf39DtWn60vIxOWMp1OAUj2u9Ko3Vt9JhfAAC4P+dcJWR1k/iM9XL
	 4u090cCAZVTixpXrqSNnaFbcIRnbkvNX6v/RWthWYR/zhGOm7ko7ZyGxBHDeLvNUKU
	 Qjzal9JIXybYQ==
Date: Tue, 8 Dec 2026 10:01:52 +0000
From: Lee Jones <lee@kernel.org>
To: "Srivatsa S. Bhat (Microsoft)" <srivatsa@csail.mit.edu>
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
Message-ID: <20261208100152.GS12361@kernel.org>
References: <20261208-fix-cpuhp-state-names-v2-0-c358f263e6de@csail.mit.edu>
 <20261208-fix-cpuhp-state-names-v2-10-c358f263e6de@csail.mit.edu>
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
In-Reply-To: <20261208-fix-cpuhp-state-names-v2-10-c358f263e6de@csail.mit.edu>

I'm not against the patch necessarily, but all of your subject lines are
whack!  Please use Git and align with the subsystems that you're
submitting to:

`git log --oneline -- <subsystem>`

On Tue, 08 Dec 2026, Srivatsa S. Bhat (Microsoft) wrote:

> The CPU LED trigger registers its CPU hotplug callbacks at
> CPUHP_AP_ONLINE_DYN, but names the state "leds/trigger:starting".
> This is misleading because the 'starting' suffix denotes the earlier,
> interrupts-disabled STARTING section, and not the ONLINE section.
> 
> Rename it to "leds/trigger:online", following the naming convention
> documented in Documentation/core-api/cpu_hotplug.rst.
> 
> Also, rename the registered CPU hotplug startup and teardown callbacks
> to match the states that they are associated with.
> 
> No functional change intended, except for the update to the name string,
> which gets reflected in sysfs output and instrumentation.
> 
> Reviewed-by: Prasanna Kumar T S M <ptsm@linux.microsoft.com>
> Signed-off-by: Srivatsa S. Bhat (Microsoft) <srivatsa@csail.mit.edu>
> ---
>  drivers/leds/trigger/ledtrig-cpu.c | 8 ++++----
>  1 file changed, 4 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/leds/trigger/ledtrig-cpu.c b/drivers/leds/trigger/ledtrig-cpu.c
> index 679323c2ccda..5e3cb6c98843 100644
> --- a/drivers/leds/trigger/ledtrig-cpu.c
> +++ b/drivers/leds/trigger/ledtrig-cpu.c
> @@ -120,13 +120,13 @@ static struct syscore ledtrig_cpu_syscore = {
>  	.ops = &ledtrig_cpu_syscore_ops,
>  };
>  
> -static int ledtrig_online_cpu(unsigned int cpu)
> +static int ledtrig_cpu_online(unsigned int cpu)
>  {
>  	ledtrig_cpu(CPU_LED_START);
>  	return 0;
>  }
>  
> -static int ledtrig_prepare_down_cpu(unsigned int cpu)
> +static int ledtrig_cpu_offline(unsigned int cpu)
>  {
>  	ledtrig_cpu(CPU_LED_STOP);
>  	return 0;
> @@ -163,8 +163,8 @@ static int __init ledtrig_cpu_init(void)
>  
>  	register_syscore(&ledtrig_cpu_syscore);
>  
> -	ret = cpuhp_setup_state(CPUHP_AP_ONLINE_DYN, "leds/trigger:starting",
> -				ledtrig_online_cpu, ledtrig_prepare_down_cpu);
> +	ret = cpuhp_setup_state(CPUHP_AP_ONLINE_DYN, "leds/trigger:online",
> +				ledtrig_cpu_online, ledtrig_cpu_offline);
>  	if (ret < 0)
>  		pr_err("CPU hotplug notifier for ledtrig-cpu could not be registered: %d\n",
>  		       ret);
> 
> -- 
> 2.43.0
> 

-- 
Lee Jones
