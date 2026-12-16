Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797400239;
	b=pyfHidkqgOf9quD5M2K/XO5TxTu4+MCk1A3IKz7bVyRcCITXEDZYL1BwhXeJBXO4s24y
	 ng80tKB9+aq2SBYp8DcwOhlPgwjSFPw/pLmGH8eDX3g0Ny6vWqfahy1l2bwDl6tXV3VVS
	 W5EM3lJ3M18TSJqAX3wEsABNqrwkrQ+DoLBxx01b8v9kcuyN/gP1uNSHfZilfl/TLJ8f0
	 /jXtNgf+NwNAKYaSIYMN+tBG2aaJV+k6GIOrcKzIg5eCWKfWSqbrUfuJKQnu1nkWN4Xy7
	 wgDBgMqEdkVWrAa40Osfe1nayoCMErl7HdaZNsdEfyW3Qv1qWffhCBdsieOvIxvQbjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797400239;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=xoGNKWMTNLXyqH7GGZEIF3UcFCiGevbtkQRx/RyGO0Q=;
	b=EyX2jmIcB0Y4hgbU9xtJTT8a+GbzMmCZT98Jj8XxWC2zdJ/ZiWA86RakGmxmsKR49iPB
	 RNWfCLZC/uJ1hGuW2YA3zFo0owRxLfGAXokoeFDpfnB7u8UDT5SEj4NyHNlNTw+EDctFt
	 aGhos4DM6QQ/OUup/Vx4wZvkqWHls+ZrZ7vxFTCKw/Hcl4wTidZOTdvzLZhSKcWihNm+k
	 pHIUVXPzUf40z6CWC75yLHAbp0iHXBq/XmIsCXAprdODoYliUsFkV0kbpLvMjgeE2jjbX
	 AVG2Gg7xaVejcha/1/RjjJWnwpCCo90Kq/yQkU1poOyzeMBqQBWYLvlF2JiFCNQlR7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YerqLbw1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3801606A688;
	Wed, 16 Dec 2026 05:50:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YerqLbw1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 73C9E1F01562;
	Wed, 16 Dec 2026 05:50:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797400238;
	bh=xoGNKWMTNLXyqH7GGZEIF3UcFCiGevbtkQRx/RyGO0Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YerqLbw1wNvoWi5qcIbEb8nKjzEiiH+nd4iC5Gq6vK2w4IPY/BXomz23a+naYdGLF
	 xaZUqU9n5vG6TqKGo0+w1YIAE5YnxaH3aTCRw4fRzMyijzncKmkomChIhQaxE5weSt
	 DjmTaqMI0AnFMWJ4BNyLH9888OYBOIaTGx3gpIexBraZoOX/677qI/y0vO2Z9vXu05
	 1ee+B23FD388p9iYStRxhw7R3YcmQNxmeohMH2rL5jzsYnaXo7gC33pgy/UrN583+g
	 ISGDaifx8AUUqURAn0M8qe3JjlZdEzZWWf/RrOf5azuZTkNiZPEgaRJy2emizSD/Mf
	 AII1ch5vXMpZw==
Message-ID: <sashiko-outbox-272212@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v5 13/16] selftests/perf_events: Add Minimal DWARF
 CFI deferred user unwind test
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>, linux-trace-kernel@vger.kernel.org
Cc: linux-s390@vger.kernel.org, linux-perf-users@vger.kernel.org, "Heiko
 Carstens" <hca@linux.ibm.com>, "Vasily Gorbik" <gor@linux.ibm.com>, "Alexander
 Gordeev" <agordeev@linux.ibm.com>, "Christian Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261216053228.145757-14-irogers@google.com>
References: <20261216053228.145757-1-irogers@google.com>
 <20261216053228.145757-14-irogers@google.com>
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
Date: Wed, 16 Dec 2026 05:50:38 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] selftests/perf_events: unwind_user_cfi omits kselftest_harness
  isolation
--

commit da47c53ed7b57f3f431687f27702cc3de2305091
Author: Ian Rogers <irogers@google.com>

selftests/perf_events: Add Minimal DWARF CFI deferred user unwind test

This commit adds a multi-architecture kselftest (unwind_user_cfi) to verify
deferred user-space DWARF CFI callchain unwinding across SP-based, VLA,
stack-realigned, shrink-wrapped, JIT, PLT, and perlasm leaf frames.

> diff --git a/tools/testing/selftests/perf_events/unwind_user_cfi.c b/tool=
s/testing/selftests/perf_events/unwind_user_cfi.c
> new file mode 100644
> index 0000000000000..8d2da9ae06dce
> --- /dev/null
> +++ b/tools/testing/selftests/perf_events/unwind_user_cfi.c

[ ... ]

> +#include <unistd.h>
> +
> +#include "kselftest.h"

[Severity: Low]
Should this test use kselftest_harness.h with FIXTURE() and TEST_F() instead
of raw kselftest.h and a single unisolated main()?

The other tests in tools/testing/selftests/perf_events/ use
kselftest_harness.h, which runs each case in its own child process.  Here,
all three subtests run in main() before ksft_set_plan(3), so a fault or
_exit(1) in plt_sigsegv_handler() aborts the binary before any TAP output.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216053228.1457=
57-1-irogers@google.com?part=3D13
