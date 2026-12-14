Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797292635;
	b=Fv1ug5zVbOQp5Y/REs4QP/K866fsP6c4jZW4aUiLM8k8HAoG493Ub8EtSikvgwgdR0y5
	 XTaLxMRpXaFdREm113s0yxw9H0z/iTuKRN5QzjY66kK4TpcULuFSB4UHIn9jVgDGUzpQV
	 Zg5bVMhWDOVQVysIkuaaHo2m+JmkP96J4UuNgxwoEo1BZiRPZLtu8DG5HGbVP7rntWeMM
	 tcjlZOFINBsjsQ5VUILWO4Bnif7P8vCbtskK3tkfxWDQ10HkFII1UZKf+XqKKC1wIT2Nv
	 RwCh06AYuxEY4QMYrpH8tUBIPuyHpXcw5Hot9nLJmgAdvUQAPss7cCZogCyNjdrpywQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797292635;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=tiJ4Yu6yzvJiGiEYRqt50j/GPQgk82qg8fURmH1vNVM=;
	b=KtImYfwqRwYUL0UWyPCS+AMJCIRK0BwgFAxZ8wLxnwLtOHruDG5lJ86rTge3UH6KQ4C2
	 23eAC7yTGSSCrhVrhH4flDewDiotOkNLIaSNnnNgj/KZ5KjWoHIRVG9lBlSNzZEhwbt6v
	 /5FTcNc8Fqv1akqdeghMk8z8ZRdMZWp0DAB3T3ujPR2XNb0czUNsnSSRA+Wjqr1AbXYxI
	 Jz5gZPYOM2S1wjt2zXCBEy00ALdmSsYAwt4uBx/TKNLlmIZJsZGLH86t7iMMY20vez8vv
	 cYUdUWwpqqguCfsQmTche/ZRIxLqR8wXb3gXUhcpruOpH2s3OaHsbPdomCTPY0xeZTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CbIQcwI1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D28A7606A682;
	Mon, 14 Dec 2026 23:57:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CbIQcwI1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 681851F01564;
	Mon, 14 Dec 2026 23:57:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797292635;
	bh=tiJ4Yu6yzvJiGiEYRqt50j/GPQgk82qg8fURmH1vNVM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CbIQcwI1pgFE6ijpgAb5VNHRDZd9TD8XAh6YokpRLmLIj8cE60SwZvOR0Zm9Ki5IP
	 UgPulPtT5i5RRKXF45FSYD9tbK6usFoMZgPoLCLRyNVFtZStYBRz+01wrG3VAFTSVt
	 8gWUCgi5obkHsy55UI036CW+z7QqpscseAPAxQSooJpZ0wVBo4YTSWbgGKugEN4qwG
	 zEkarzQLOiAi0h2rykmMTFadzy6lHXQNCnE2BwbgzcAS+PpyJKelrtkBiIoU1NTddb
	 HUri2417zpAP1IariBMdcTHegtzzj4juSTwcNZYWeg5lARi69vHhz7CWnGCkthaAHy
	 hMTEgbmjQr5nA==
Message-ID: <sashiko-outbox-269655@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v4 00/15] unwind_user: Minimal DWARF CFI user-space
 unwinding
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>
Cc: linux-s390@vger.kernel.org, linux-perf-users@vger.kernel.org, "Heiko
 Carstens" <hca@linux.ibm.com>, "Vasily Gorbik" <gor@linux.ibm.com>, "Alexander
 Gordeev" <agordeev@linux.ibm.com>, "Christian Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261214233628.2800829-1-irogers@google.com>
References: <20261214233628.2800829-1-irogers@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 23:57:15 +0000

Sashiko has finished reviewing this 15-patch series:

- Patches 2, 4, 5, 7, 8, 11, 13, and 14: no issues found.
- Patch 1 ("unwind: Add Minimal DWARF CFI bytecode interpreter"): 1
  potential issue (1 Medium)
- Patch 3 ("unwind_user: Support Minimal DWARF CFI user-space un..."): 4
  potential issues (2 Medium, 2 Low)
- Patch 6 ("x86: unwind_user: Support Minimal DWARF CFI user unw..."): 2
  potential issues (1 Medium, 1 Low)
- Patch 9 ("s390/vdso: Keep function symbols in vDSO"): 1 potential
  issue (1 Low)
- Patch 10 ("s390: unwind_user: Support Minimal DWARF CFI user un..."):
  1 potential issue (1 Medium)
- Patch 12 ("selftests/perf_events: Add Minimal DWARF CFI deferre..."):
  2 potential issues (2 Low)
- Patch 15: skipped (not reviewed).

Detailed reviews have been sent as separate replies to patches 1, 3, 6,
9, 10, and 12.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214233628.2800=
829-1-irogers@google.com
