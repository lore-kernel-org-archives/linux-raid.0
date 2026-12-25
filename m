Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798171499;
	b=0YRs8GY7lrr9hg5Uy2vcMt1DLLNbNuWeTPXGH9oHH5FBNiDxoKWUoauEqyMIfOXhS1mG
	 4iVFNctJYPcUBpqR5ytydm+lZlBLBE68FiFVCpUMbp34N2Atrje+kb5VXJ+/bngS0z/jo
	 Iu5caDd5FGIuPVedNb5dtPPf2SbQPcbgIffhwIjLSYln3yLAtTqDJ4oCgNhn6u+FgHQdO
	 VyGjctnKHjrT6hVP57egLOQGZLSrPYmEBpFR5LHFp032dJkpQgPaGmB0Tu9GD1EusmDFP
	 gN10gXE9eXMJfo4QesZdmxRx+1pFcPrdftwDmnzs6GtkqgkFyGYlFQU4g3jys4dSxeg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798171499;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=beClXYGWMyUQ/f00wyrbL1JfFc9v9ygnBsB52dupeiI=;
	b=n5+OjUSFs2lauWMrELYZopVqqHKIqqUD5SMz4k1V9rSgCVBGnfeyZ8YwX7UGoW48FE9m
	 P76xMd+AUa31jasfQXjLnhjDudUb6mV4tC1C3rCp0Axf53T0gaK3xK5k9rf+UvDoijViB
	 OmoS0YSeeC1ODmHIkm56QVRhtjaCr+XVAAm82LfdxgM/z0ib2u3tH8S2Pzw+dHyWxMjat
	 ApjceNrAQFvq7gcRlVBShjKXxBICXQ3lM1FGBUw4jkiN1R5agHYcQPkK3CumEJl46Aeph
	 9HDZYwiCESo13BriB5Nm3+rUxgzVnlsLVeRurlYut1VW+EPwEiuZZhjcHyBkPdZRZQw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mKJ4e9aT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.181
Received: from mail-yw1-f181.google.com (mail-yw1-f181.google.com [209.85.128.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D99A1606A31A
	for <linux-raid@vger.kernel.org>; Fri, 25 Dec 2026 04:04:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D99A1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mKJ4e9aT
Received: by mail-yw1-f181.google.com with SMTP id 00721157ae682-8b9217a01f6so24402027b3.0
        for <linux-raid@vger.kernel.org>; Thu, 24 Dec 2026 20:04:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798171498; cv=none;
        d=google.com; s=arc-20260327;
        b=D/HITQO9pEes7cIkPw4Fc7C2SFd3oZPWzu5iqlv6PUYLZlAwt1QEqlvdKNC02GUC9N
         SGZRCzqzdt4NVWYt6BMpDXxGJmFx5gwc9Iv/yzxRNvqA57btpQRQHhMX4NHtnfC78DlO
         /KkMSdy6aUlYjMbE5kYkKQlUL6DAqUwNSI93t4SIzCDcWGVyBJ/DP3y/S3HpdhxmcomR
         53FSR3LJ9BoR8KidEyLFmpDdJzlVjsG/DAWgxt1/H3TuMFcZ1WGpqYHA4rNkDSRNtoWU
         kfv0Uo6rYfLQGniW81l6kIiJTYAMPCFxdLVrqdQ6tfuTM/hlTTNifgxAVMQ8emOmoa36
         Et6A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=beClXYGWMyUQ/f00wyrbL1JfFc9v9ygnBsB52dupeiI=;
        fh=AqSNIxfq/xy0QsKCXVz5xNXGlpEOM9Cn+94imejzvxw=;
        b=NktwIFTzEsZfHfuBVjl/GwGJd7XTn1tCEMBCW01RjSrQ0slzUXWeMQw+2LpAVmmTPe
         dOwPMqcRz2Xtv7XaGfXAGXIjpvMCL+qc4cTPMbVN3tqN/KAlA8i5W1tDH8Ssbk3xLk/k
         CkOt/rIKTzIdgs6kNe91xiOPa4liyrCZo4foTmB1m4eFhf1/bQFAq1bVumk4kmL/xjGz
         KXDMeeIMy4H6nhb2uY4kG2GoW1AlWCJtnK5qK9/uqcJ90oD8KFMAIOv093eRMJgDGkKa
         g6zt6JhyDBsosSm4t8YYVtWMPpbE2ZO2rjKEjhYBzTFh0G+20trjaK2fnMTcPQlAJmmZ
         mRXQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798171498; x=1798776298; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=beClXYGWMyUQ/f00wyrbL1JfFc9v9ygnBsB52dupeiI=;
        b=mKJ4e9aTag/8QaWDeuXXF20ZtB7z6JcXm8GhLv46NtNvGa3R1MKm53L8+phKbWg+9s
         s7rx73WUdBSIHAo2fOCHEx8xtG9qdFzpKxYZR3ub29rIUj2v7S78VSjs4OVmLYDr9nHV
         OjezuJxHihAsXyFVVrB4ToPCwiPcoDE2OAF33aSzT65LuCXK8cqLeWe8zG8Jk+KihpO4
         hMJAN2S+DjzT4jMeA37gUnxK56zdSLvJ063An1Ru6lxBCY4+H7tgXoJBCe7tBPWz22u7
         06OGvRqAPWLYnNsaLa2JqIL7setB3f9N7BrhgKe20nGb8LDAl7nJsuu6YerzYbvqA2xx
         cCuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798171498; x=1798776298;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=beClXYGWMyUQ/f00wyrbL1JfFc9v9ygnBsB52dupeiI=;
        b=h7QiCOmW+L9j71Cs9dscyCXYjOXIA3DrrDKvd8olhnnYmxWaCnW0ZWVpFv114Lvjm/
         f/j4AE+q8mReda3ouLI9JsNbeIdgb7864xhy/wTFMqdkgmIWNAiIk6QIiN1SblfAdHHG
         yzHwqUqJG49s8IPpwx49wAI468r7oPFScyF/ACHT4O/BolE8+GZ42P1z9tW4BTVV1hvN
         MlWulV43H27Rs/icbowsS4XTP68qO81uShnBupcWVkhSJD0ANZltZ1lxcPCzj1nr858G
         AKA3ieYLZ4Xn3pAWlRA/RtbVmKCcW//kHBjEEIBaDLJoHwd3/HG+SE4MPkk//tk8UR14
         lgCw==
X-Forwarded-Encrypted: i=1; AL+hErHciXYKLlYYXsDlg1LFRZGfNfTFL81KpOmLdOKJHLS6WPnDvOKcMEmzc3KJxTQ5XWpOhdKDx2ur5Rbn@vger.kernel.org
X-Gm-Message-State: AB4q+uFg+aSWJ/fIAuKj633rK5xQQWvkwjqE1tGNTxMOKv0HLwSprR/W
	RJAuK65V7Xf1JuvpiSquXLKVXsGd910bp8Ir1kIcayJUUxcDE0J8FzLyKSmlonMWnPL8FCQJ8xE
	YfAosv6nlbFDib4TAq0e1t/4GgY0dC6A=
X-Gm-Gg: AZFdTZeygg6oeIunGO4iHxwrftuTjdjO1RuxmNnrkyqHf0hQtowFY6dG4wfaGy0h2j3
	YjHx1HvzEKkDxIsQ2zxqlsNZC2v2OqlbendDUF1U9rVTPQXpXP8sWOT1/QrPgTd/pWI452Gr3lY
	iHZZbl3ZsWsDTprzylj+txe2C5rdrxghUACjz4wckj33T0IT+5OzLzGuWRlHQPi3UfAEOq5VBMc
	y+POwThX8tpUdEloXbFMq/KktrrBgPoux1mBcaG6VHEfyd6c2+hqHu7AfwPJDd4ia6pH4WuzzFw
	xXNUcpxY8Ebq67085jPSAfVHC3jOHps272l4Ajmzm8ykhTXg9Z+HMXPlnshNXZlhxunFPu0HoTQ
	4V8KHXh7pw4zHRPjrnrwKlTiibQtf6+PZVOkWccfPJHyxWo8oOvwrm+pRSqjD6lIsltCFuHkYbD
	xls2Evhb52yoG5PZUm+Q==
X-Received: by 2002:a05:690e:4507:20b0:680:c48f:aa8a with SMTP id
 956f58d0204a3-6820e996834mr2599398d50.2.1798171497698; Thu, 24 Dec 2026
 20:04:57 -0800 (PST)
X-Mailing-List: linux-raid@vger.kernel.org
List-Id: <linux-raid.vger.kernel.org>
List-Post: <mailto:linux-raid@vger.kernel.org>
List-Help: <mailto:linux-raid+help@vger.kernel.org>
List-Subscribe: <mailto:linux-raid+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-raid+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-raid+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Suryansh Sijwali <suryanshss1011@gmail.com>
Date: Thu, 24 Dec 2026 23:04:47 -0500
X-Gm-Features: Aa3M54pOobJzJ8ldSUxmSD4J1_Y-4SASmZ8whK75cQO5llayjPBWicrtfoyHMYE
Message-ID: <CADM8ODaWvtGamgomaLem0Sw5_Rgn2NPBg7zd84Fg2pCG3xDg=Q@mail.gmail.com>
Subject: [5.10.y-cip] md/raid5: failing one disk too many returns success
 while the array breaks
To: cip-dev@lists.cip-project.org
Cc: pavel@nabladev.com, nobuhiro.iwamatsu.x90@mail.toshiba, 
	linux-raid@vger.kernel.org, song@kernel.org, yukuai@fygo.io
Content-Type: text/plain; charset="UTF-8"

Hi,

On linux-5.10.y-cip (tested at e9ad9589299e, after v5.10.276-cip81),
failing one more disk than a RAID5/6 array can lose, through sysfs or
SET_DISK_FAULTY, returns success although the array is now broken. The
caller should get -EBUSY.

5.10.y took 57668f0a4cc4 ("raid5: introduce MD_BROKEN", 0f03885059c1
in 5.10) without the patch before it in the series, 9631abdbf406 ("md:
Set MD_BROKEN for RAID1 and RAID10"). That one makes state_store() and
set_disk_faulty() return -EBUSY when MD_BROKEN is set. 5.10.y still
checks the Faulty flag, which raid5 now always sets.

QEMU, x86_64, 3-disk RAID5 on RAM disks, second disk failed with "echo
faulty > /sys/block/md0/md/dev-ram1/state":

  before 57668f0a4cc4     -EBUSY, array still works (degraded)
                          (tested as 5.10.276 with it reverted)
  5.10.y-cip              success, array_state "broken", I/O errors
  with the small fix      -EBUSY, array_state "broken", I/O errors

RAID6 (third disk) through sysfs and RAID5 through the ioctl behave
the same way.

The impact is limited: it needs root, and mdadm 4.3 refuses such a
request itself. Other tools that use sysfs or the ioctl can get the
wrong answer.

The small fix is in drivers/md/md.c only: state_store() and
set_disk_faulty() return -EBUSY if Faulty is not set or MD_BROKEN is
set. RAID1 behaves as before in my test. This is the same condition
that Kenta Akagi's pending series uses:
https://lore.kernel.org/linux-raid/20260105144025.12478-2-k@mgml.me/

Taking 9631abdbf406 itself also gives the right answer, and it
cherry-picks cleanly. But it makes RAID1 stop writes when its last
disk is asked to fail, and that series reports that it broke failfast
on RAID1 and RAID10, which I did not find fixed in mainline yet.

I am sending this to CIP because 5.10.y itself has ended. Would you
accept the small fix, although it is not a mainline commit, or do you
prefer 9631abdbf406? I can send either as a patch.

I found this while studying stable backports that miss a prerequisite
patch. Claude Opus 5.6 (an AI model) assisted with finding and testing
it.

If this leads to a fix, I would appreciate being credited in the commit:

Reported-by: Suryansh Sijwali <suryanshss1011@gmail.com>

Thanks,
Suryansh Sijwali
